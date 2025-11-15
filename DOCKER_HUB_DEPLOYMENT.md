# Docker Hub Deployment - News Sentiment App

## 🎉 Deployment Status: **SUCCESS**

---

## 📦 Docker Hub Image Information

**Docker Hub URL:**  
https://hub.docker.com/r/anjo3902/news-sentiment-app

**Image Name:**  
`anjo3902/news-sentiment-app:latest`

**Image Digest:**  
`sha256:3ee712394b1d5bf8e65564398670e5101391f2abdf70110650baadcbb3db5a00`

**Image Size:**  
2.16GB

**Last Updated:**  
November 15, 2025

---

## ✅ Verification Steps Completed

1. ✅ **Build**: Docker image built successfully locally
2. ✅ **Local Test**: Container runs and Streamlit accessible at `http://localhost:8501`
3. ✅ **Tag**: Image tagged for Docker Hub
4. ✅ **Login**: Authenticated with Docker Hub (username: anjo3902)
5. ✅ **Push**: Image pushed successfully to Docker Hub
6. ✅ **Pull Test**: Image pulled from Docker Hub successfully
7. ✅ **Remote Run Test**: Container started from Docker Hub image and working

---

## 🚀 How to Use This Docker Image

### Pull the Image

```powershell
docker pull anjo3902/news-sentiment-app:latest
```

### Run the Container

**With environment file (recommended):**
```powershell
docker run -d -p 8501:8501 --env-file .env --name news-sentiment anjo3902/news-sentiment-app:latest
```

**With inline environment variable:**
```powershell
docker run -d -p 8501:8501 -e GNEWS_API_KEY=your_api_key_here --name news-sentiment anjo3902/news-sentiment-app:latest
```

### Access the App

Open your browser and navigate to:
```
http://localhost:8501
```

### Manage the Container

**Check status:**
```powershell
docker ps -a
```

**View logs:**
```powershell
docker logs news-sentiment
```

**Follow logs in real-time:**
```powershell
docker logs -f news-sentiment
```

**Stop container:**
```powershell
docker stop news-sentiment
```

**Start container:**
```powershell
docker start news-sentiment
```

**Remove container:**
```powershell
docker rm news-sentiment
```

---

## 🔧 Technical Details

### What's Inside the Image

- **Base Image**: Python 3.11-slim
- **Java Runtime**: OpenJDK 21 (for PySpark)
- **Key Libraries**:
  - PySpark 3.5.0 (Big Data streaming)
  - Streamlit 1.31.0 (Web UI)
  - TextBlob 0.17.1 (Sentiment analysis)
  - Pandas, Requests, Python-dotenv

### Architecture

```
┌─────────────────────────────────────┐
│  Streamlit Dashboard (Port 8501)   │
│  - Real-time metrics                │
│  - Auto-refresh                     │
│  - Start/Stop controls              │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│  PySpark Streaming Pipeline         │
│  - Fetch news from GNews API        │
│  - Process in batches               │
│  - TextBlob sentiment analysis      │
│  - Save to CSV                      │
└─────────────────────────────────────┘
```

### Port Configuration

- **Internal**: Container listens on `0.0.0.0:8501`
- **External**: Host maps to `localhost:8501`
- **Mapping**: `-p 8501:8501`

### Environment Variables Required

| Variable | Description | Example |
|----------|-------------|---------|
| `GNEWS_API_KEY` | GNews API key for fetching news | `abc123xyz...` |

### Health Check

The container includes a health check:
```dockerfile
HEALTHCHECK CMD curl --fail http://localhost:8501/_stcore/health || exit 1
```

Check health status:
```powershell
docker inspect --format='{{.State.Health.Status}}' news-sentiment
```

---

## 🐛 Troubleshooting

### Issue: Port Already in Use

**Error:**
```
Bind for 0.0.0.0:8501 failed: port is already allocated
```

**Solution:**
```powershell
# Find container using port 8501
docker ps --format "{{.ID}} {{.Ports}}" | Select-String "8501"

# Stop the container
docker stop <container_id>

# Or use a different port
docker run -d -p 8502:8501 --env-file .env anjo3902/news-sentiment-app:latest
# Then access at http://localhost:8502
```

### Issue: Container Exits Immediately

**Check logs:**
```powershell
docker logs news-sentiment
```

**Common causes:**
- Missing `.env` file or `GNEWS_API_KEY`
- Syntax errors in Python files (shouldn't happen with this image)
- Port conflict

### Issue: Cannot Access localhost:8501

**Verify container is running:**
```powershell
docker ps
```

**Check port mapping:**
```powershell
docker port news-sentiment
```

**Verify Docker Desktop is running** and WSL2 integration is enabled (Settings → Resources → WSL Integration)

### Issue: Slow Performance

The image is 2.16GB due to:
- PySpark and Hadoop dependencies
- Java runtime (OpenJDK 21)
- Python ML libraries

**First run** may take time to:
- Download image layers
- Initialize Spark session
- Start Streamlit

**Subsequent runs** use cached layers and start faster.

---

## 📊 Project Requirements Met

✅ **Dockerized the News Sentiment Classification App**  
✅ **Created Dockerfile** with optimized layers and caching  
✅ **Built and tested image locally** - verified Streamlit works  
✅ **Pushed public Docker image to Docker Hub**  
✅ **Docker Hub URL provided**: https://hub.docker.com/r/anjo3902/news-sentiment-app  
✅ **Original work** - unique implementation with TextBlob + PySpark streaming

---

## 🎓 For Evaluation/Submission

**Submit this Docker Hub URL:**
```
https://hub.docker.com/r/anjo3902/news-sentiment-app
```

**To verify the image works:**
```powershell
# Pull and run
docker pull anjo3902/news-sentiment-app:latest
docker run -d -p 8501:8501 -e GNEWS_API_KEY=your_key anjo3902/news-sentiment-app:latest

# Access in browser
# http://localhost:8501
```

**Expected output:**
- Streamlit dashboard loads
- Metrics display (total news, positive/negative counts)
- Start/Stop analyzer buttons work
- Real-time streaming updates

---

## 🔄 Automated Deployment Script

The repository includes `deploy-to-dockerhub.ps1` which automates:

1. Prerequisites check
2. Cleanup existing containers
3. Build Docker image
4. Test locally
5. Tag for Docker Hub
6. Login verification
7. Push to Docker Hub (with retry logic)
8. Optional: Pull test from Docker Hub

**Run with:**
```powershell
.\deploy-to-dockerhub.ps1 -DockerHubUsername "anjo3902"
```

---

## 📝 Additional Notes

- **Image visibility**: Public (anyone can pull)
- **GitHub repo**: https://github.com/anjo3902/news_sentiment_bigdata
- **License**: Not specified (add if needed)
- **Support**: Check repository README for setup instructions

---

**Deployment Date:** November 15, 2025  
**Deployed By:** anjo3902  
**Status:** ✅ Production Ready
