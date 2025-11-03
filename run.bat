@echo off
echo ========================================
echo Running News Sentiment Dashboard
echo ========================================
echo.
echo Starting container...
echo Dashboard will be available at: http://localhost:8501
echo.
echo Press Ctrl+C to stop
echo.

docker run -p 8501:8501 --name news-sentiment-dashboard news-sentiment-app
