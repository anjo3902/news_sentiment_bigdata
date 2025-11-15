# Quick Reference - Docker Hub Deployment

## 🚀 For Your Submission

**Docker Hub URL:**
```
https://hub.docker.com/r/anjo3902/news-sentiment-app
```

---

## ✅ What Was Done

1. ✅ Containerized News Sentiment App with PySpark + Streamlit
2. ✅ Created optimized Dockerfile (2.16GB image with Java + PySpark)
3. ✅ Tested locally - app works at http://localhost:8501
4. ✅ Pushed to Docker Hub successfully
5. ✅ Verified pull and run from Docker Hub works
6. ✅ Created automated deployment script

---

## 🏃 Quick Commands

### Pull and Run Your Image

```powershell
# Pull from Docker Hub
docker pull anjo3902/news-sentiment-app:latest

# Run with your API key
docker run -d -p 8501:8501 -e GNEWS_API_KEY=your_key_here --name my-news-app anjo3902/news-sentiment-app:latest

# Access in browser
start http://localhost:8501
```

### Container Management

```powershell
# Check status
docker ps

# View logs
docker logs my-news-app

# Stop
docker stop my-news-app

# Start again
docker start my-news-app

# Remove
docker rm my-news-app
```

---

## 📁 Files in This Project

| File | Purpose |
|------|---------|
| `Dockerfile` | Build instructions for the image |
| `requirements.txt` | Python dependencies |
| `app.py` | Streamlit dashboard |
| `sentiment_analysis.py` | PySpark streaming + sentiment logic |
| `.env` | API key (GNEWS_API_KEY) |
| `deploy-to-dockerhub.ps1` | Automated deployment script |
| `DOCKER_HUB_DEPLOYMENT.md` | Full deployment documentation |

---

## 🎓 For Instructor Verification

**Image is public and accessible at:**
https://hub.docker.com/r/anjo3902/news-sentiment-app

**To verify it works:**
```bash
docker pull anjo3902/news-sentiment-app:latest
docker run -d -p 8501:8501 -e GNEWS_API_KEY=demo_key anjo3902/news-sentiment-app:latest
# Visit http://localhost:8501
```

**What they'll see:**
- Streamlit dashboard with news sentiment analysis
- Real-time metrics
- PySpark streaming pipeline processing news batches
- Start/Stop analyzer controls

---

## 🔍 Image Details

- **Base**: Python 3.11-slim + OpenJDK 21
- **Size**: 2.16GB
- **Architecture**: PySpark streaming + Streamlit UI
- **Sentiment**: TextBlob (lightweight, fast)
- **Public**: Yes (no authentication needed to pull)
- **Status**: Production ready

---

## ⚠️ Important Notes

1. **Port 8501** must be free on your machine
2. **GNEWS_API_KEY** must be provided via `-e` or `--env-file`
3. First container startup takes 10-15 seconds (Spark initialization)
4. **Docker Desktop** must be running

---

## 🆘 If Something Goes Wrong

**Container not starting?**
```powershell
docker logs <container_name>
```

**Port already in use?**
```powershell
# Use different port
docker run -d -p 8502:8501 ... anjo3902/news-sentiment-app:latest
# Access at http://localhost:8502
```

**Can't pull image?**
- Check internet connection
- Verify Docker Hub is accessible
- Try: `docker login` (though not needed for public images)

---

## 📞 Support

- GitHub Repo: https://github.com/anjo3902/news_sentiment_bigdata
- Docker Hub: https://hub.docker.com/r/anjo3902/news-sentiment-app

---

**Last Updated:** November 15, 2025  
**Deployment Status:** ✅ Success  
**Currently Running:** Container `news-sentiment-hub` at http://localhost:8501
