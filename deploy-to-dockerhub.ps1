<#
.SYNOPSIS
    Automated Docker Hub Deployment Script
.DESCRIPTION
    Automates: build -> test -> tag -> push -> verify to Docker Hub
.PARAMETER DockerHubUsername
    Your Docker Hub username (will prompt if not provided)
.PARAMETER ImageName
    Docker image name (default: news-sentiment-app)
.PARAMETER Tag
    Image tag (default: latest)
.EXAMPLE
    .\deploy-to-dockerhub.ps1
    .\deploy-to-dockerhub.ps1 -DockerHubUsername "myusername"
#>

param(
    [Parameter(Mandatory=$false)]
    [string]$DockerHubUsername = "",
    
    [Parameter(Mandatory=$false)]
    [string]$ImageName = "news-sentiment-app",
    
    [Parameter(Mandatory=$false)]
    [string]$Tag = "latest"
)

function Write-Step {
    param([string]$Message)
    Write-Host "`n========================================" -ForegroundColor Cyan
    Write-Host "  $Message" -ForegroundColor Cyan
    Write-Host "========================================`n" -ForegroundColor Cyan
}

function Write-SuccessMsg {
    param([string]$Message)
    Write-Host "SUCCESS: $Message" -ForegroundColor Green
}

function Write-ErrorMsg {
    param([string]$Message)
    Write-Host "ERROR: $Message" -ForegroundColor Red
}

function Write-InfoMsg {
    param([string]$Message)
    Write-Host "INFO: $Message" -ForegroundColor Yellow
}

# Step 0: Prerequisites Check
Write-Step "Step 0: Checking Prerequisites"

try {
    docker ps | Out-Null
    Write-SuccessMsg "Docker Desktop is running"
} catch {
    Write-ErrorMsg "Docker Desktop is not running or not installed"
    Write-InfoMsg "Please start Docker Desktop and try again"
    exit 1
}

if ([string]::IsNullOrWhiteSpace($DockerHubUsername)) {
    Write-Host "`nEnter your Docker Hub username: " -NoNewline -ForegroundColor Yellow
    $DockerHubUsername = Read-Host
}

if ([string]::IsNullOrWhiteSpace($DockerHubUsername)) {
    Write-ErrorMsg "Docker Hub username is required"
    exit 1
}

$DockerHubUsername = $DockerHubUsername.ToLower()
$FullImageName = "$DockerHubUsername/$ImageName"
$FullImageTag = "${FullImageName}:${Tag}"
$LocalImageName = "news-sentiment-app:local"

Write-InfoMsg "Local image name: $LocalImageName"
Write-InfoMsg "Docker Hub image: $FullImageTag"

# Step 1: Clean up existing containers
Write-Step "Step 1: Cleaning Up Existing Containers"

# Stop ALL containers using port 8501
$ContainersOnPort = docker ps --format "{{.ID}} {{.Ports}}" | Select-String "8501" | ForEach-Object { ($_ -split " ")[0] }
if ($ContainersOnPort) {
    Write-InfoMsg "Stopping containers using port 8501..."
    foreach ($ContainerId in $ContainersOnPort) {
        $ContainerName = docker inspect --format="{{.Name}}" $ContainerId 2>$null
        Write-InfoMsg "Stopping container: $ContainerName ($ContainerId)"
        docker stop $ContainerId 2>$null | Out-Null
        docker rm $ContainerId 2>$null | Out-Null
    }
    Write-SuccessMsg "Freed port 8501"
} else {
    Write-InfoMsg "Port 8501 is available"
}

$ExistingContainers = docker ps -a --filter "ancestor=$LocalImageName" --format "{{.ID}}" 2>$null
if ($ExistingContainers) {
    Write-InfoMsg "Cleaning up old test containers..."
    docker stop $ExistingContainers 2>$null | Out-Null
    docker rm $ExistingContainers 2>$null | Out-Null
}

$TestContainer = docker ps -a --filter "name=news-sentiment-test" --format "{{.ID}}" 2>$null
if ($TestContainer) {
    Write-InfoMsg "Removing container 'news-sentiment-test'..."
    docker stop news-sentiment-test 2>$null | Out-Null
    docker rm news-sentiment-test 2>$null | Out-Null
}

$HubContainer = docker ps -a --filter "name=news-sentiment-hub" --format "{{.ID}}" 2>$null
if ($HubContainer) {
    Write-InfoMsg "Removing container 'news-sentiment-hub'..."
    docker stop news-sentiment-hub 2>$null | Out-Null
    docker rm news-sentiment-hub 2>$null | Out-Null
}

Write-SuccessMsg "Cleanup complete"

# Step 2: Build Docker Image
Write-Step "Step 2: Building Docker Image"

Write-InfoMsg "Building image: $LocalImageName"
Write-InfoMsg "This may take several minutes (downloading dependencies)..."

$BuildOutput = docker build -t $LocalImageName . 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-ErrorMsg "Docker build failed"
    Write-Host $BuildOutput
    exit 1
}

Write-SuccessMsg "Docker image built successfully: $LocalImageName"

# Step 3: Test Image Locally
Write-Step "Step 3: Testing Image Locally"

Write-InfoMsg "Starting container on port 8501..."

$ContainerId = docker run -d --env-file .env -p 8501:8501 --name news-sentiment-test $LocalImageName 2>&1

if ($LASTEXITCODE -ne 0) {
    Write-ErrorMsg "Failed to start container"
    Write-Host $ContainerId
    exit 1
}

Write-SuccessMsg "Container started: news-sentiment-test"
Write-InfoMsg "Waiting 10 seconds for Streamlit to initialize..."
Start-Sleep -Seconds 10

$ContainerStatus = docker ps --filter "name=news-sentiment-test" --format "{{.Status}}"
if ([string]::IsNullOrWhiteSpace($ContainerStatus)) {
    Write-ErrorMsg "Container exited unexpectedly"
    Write-InfoMsg "Container logs:"
    docker logs news-sentiment-test
    docker rm news-sentiment-test 2>$null | Out-Null
    exit 1
}

Write-SuccessMsg "Container is running: $ContainerStatus"

Write-InfoMsg "Container logs (last 20 lines):"
docker logs --tail 20 news-sentiment-test

$PortMapping = docker port news-sentiment-test 8501
Write-SuccessMsg "Port mapping: $PortMapping"

Write-Host "`n========================================"  -ForegroundColor Green
Write-Host "  Test the app in your browser:" -ForegroundColor Green
Write-Host "  http://localhost:8501" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Green

Write-Host "Press Enter after you verify the app works in your browser..." -ForegroundColor Yellow
Read-Host

Write-InfoMsg "Stopping test container..."
docker stop news-sentiment-test | Out-Null
docker rm news-sentiment-test | Out-Null
Write-SuccessMsg "Test container removed"

# Step 4: Check Docker Login
Write-Step "Step 4: Verifying Docker Hub Login"

$LoginCheck = docker info 2>&1 | Select-String "Username"
if ($LoginCheck) {
    Write-SuccessMsg "Already logged in to Docker Hub"
} else {
    Write-InfoMsg "Please login to Docker Hub:"
    docker login
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorMsg "Docker login failed"
        exit 1
    }
    Write-SuccessMsg "Logged in to Docker Hub"
}

# Step 5: Tag Image for Docker Hub
Write-Step "Step 5: Tagging Image for Docker Hub"

Write-InfoMsg "Tagging $LocalImageName as $FullImageTag"
docker tag $LocalImageName $FullImageTag

if ($LASTEXITCODE -ne 0) {
    Write-ErrorMsg "Failed to tag image"
    exit 1
}

Write-SuccessMsg "Image tagged: $FullImageTag"

# Step 6: Push to Docker Hub
Write-Step "Step 6: Pushing to Docker Hub"

Write-InfoMsg "Pushing $FullImageTag"
Write-InfoMsg "This may take several minutes depending on image size..."

$MaxRetries = 3
$RetryCount = 0
$PushSuccess = $false

while (-not $PushSuccess -and $RetryCount -lt $MaxRetries) {
    if ($RetryCount -gt 0) {
        Write-InfoMsg "Retry attempt $RetryCount of $MaxRetries..."
        Start-Sleep -Seconds 5
    }
    
    # Enable BuildKit for better compression
    $env:DOCKER_BUILDKIT = 1
    docker push $FullImageTag
    
    if ($LASTEXITCODE -eq 0) {
        $PushSuccess = $true
        Write-SuccessMsg "Image pushed successfully to Docker Hub!"
    } else {
        $RetryCount++
        if ($RetryCount -lt $MaxRetries) {
            Write-InfoMsg "Push failed, retrying..."
        }
    }
}

if (-not $PushSuccess) {
    Write-ErrorMsg "Failed to push image to Docker Hub after $MaxRetries attempts"
    Write-InfoMsg "This may be due to network issues or Docker Desktop proxy settings"
    Write-InfoMsg "You can manually retry: docker push $FullImageTag"
    exit 1
}

# Step 7: Verification
Write-Step "Step 7: Verification"

Write-SuccessMsg "Deployment completed successfully!"
Write-Host "`n========================================"  -ForegroundColor Green
Write-Host "  Your Docker Hub Image URL:" -ForegroundColor Green
Write-Host "  https://hub.docker.com/r/$FullImageName" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Green

Write-InfoMsg "To pull and run this image on any machine:"
Write-Host "  docker pull $FullImageTag" -ForegroundColor Cyan
Write-Host "  docker run -d -p 8501:8501 --env-file .env $FullImageTag" -ForegroundColor Cyan
Write-Host "`n"

# Step 8: Optional - Pull and Test from Docker Hub
Write-Host "Would you like to test pulling and running from Docker Hub? (y/n): " -NoNewline -ForegroundColor Yellow
$TestPull = Read-Host

if ($TestPull -eq 'y' -or $TestPull -eq 'Y') {
    Write-Step "Step 8: Testing Pull from Docker Hub"
    
    Write-InfoMsg "Removing local tagged image to test remote pull..."
    docker rmi $FullImageTag 2>$null | Out-Null
    
    Write-InfoMsg "Pulling from Docker Hub..."
    docker pull $FullImageTag
    
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorMsg "Failed to pull image from Docker Hub"
        exit 1
    }
    
    Write-SuccessMsg "Image pulled successfully from Docker Hub"
    
    Write-InfoMsg "Starting container from pulled image..."
    docker run -d --env-file .env -p 8501:8501 --name news-sentiment-hub $FullImageTag
    
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorMsg "Failed to start container"
        exit 1
    }
    
    Write-SuccessMsg "Container started from Docker Hub image"
    Write-InfoMsg "Waiting 10 seconds for Streamlit to start..."
    Start-Sleep -Seconds 10
    
    Write-InfoMsg "Container logs:"
    docker logs --tail 20 news-sentiment-hub
    
    Write-Host "`n========================================"  -ForegroundColor Green
    Write-Host "  Open in browser:" -ForegroundColor Green
    Write-Host "  http://localhost:8501" -ForegroundColor Cyan
    Write-Host "========================================`n" -ForegroundColor Green
    
    Write-InfoMsg "Container 'news-sentiment-hub' is running"
    Write-InfoMsg "To stop: docker stop news-sentiment-hub"
    Write-InfoMsg "To remove: docker rm news-sentiment-hub"
}

Write-Host "`n"
Write-SuccessMsg "All done!"
Write-Host "`n"
