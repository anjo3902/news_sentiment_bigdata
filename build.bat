@echo off
echo ========================================
echo Building News Sentiment Docker Container
echo ========================================
echo.
echo LIGHTWEIGHT VERSION (TextBlob)
echo This will take 5-10 minutes (ONE TIME ONLY)
echo - Installing PySpark
echo - Installing TextBlob (lightweight)
echo - Installing Streamlit
echo.
echo Press Ctrl+C to cancel, or
pause

echo.
echo Starting build...
docker build -t news-sentiment-app .

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo BUILD SUCCESSFUL!
    echo ========================================
    echo.
    echo To run the container:
    echo   docker run -p 8501:8501 news-sentiment-app
    echo.
    echo Or just double-click run.bat
    echo.
    echo Then open: http://localhost:8501
    echo.
) else (
    echo.
    echo ========================================
    echo BUILD FAILED!
    echo ========================================
    echo Check the error messages above
)

pause
