# Quick Start Guide - News Sentiment Docker App

## ✅ What Was Fixed

### Problem:
- Original used `transformers` + `torch` = ~2GB+ (60+ min build time)
- Too slow to build Docker image

### Solution:
- **Replaced with TextBlob** = ~500KB (5-10 min build time)
- Same functionality, much faster!

## 📦 Current Structure

```
news_sentiment_app/
│
├── app.py                 # Streamlit dashboard
├── sentiment_analysis.py  # PySpark + TextBlob sentiment
├── requirements.txt       # LIGHTWEIGHT dependencies
├── Dockerfile             # Docker config
├── docker-compose.yml     # Easy deployment
├── .env                   # API key
└── README.md              # Full documentation
```

## 🚀 Build and Run (3 Simple Steps)

### Step 1: Build Docker Image (5-10 minutes)
```powershell
cd "e:\big_news sentiment\news_sentiment_app"
docker build -t news-sentiment-app .
```

### Step 2: Run Container
```powershell
docker run -p 8501:8501 news-sentiment-app
```

### Step 3: Open Browser
```
http://localhost:8501
```

## 🎯 Or Use Docker Compose (Even Easier!)

```powershell
cd "e:\big_news sentiment\news_sentiment_app"
docker-compose up --build
```

Then open: http://localhost:8501

## 📊 What You'll See

- **Real-time news fetching** from GNews API
- **Sentiment analysis** using TextBlob (fast & accurate)
- **PySpark streaming** for data processing
- **Interactive dashboard** with charts and metrics

## 🔧 Dependencies (Lightweight!)

| Package | Size | Purpose |
|---------|------|---------|
| streamlit | ~10MB | Web dashboard |
| pyspark | ~200MB | Data streaming |
| pandas | ~20MB | Data processing |
| textblob | ~500KB | Sentiment analysis ✨ |
| requests | ~100KB | API calls |

**Total: ~250MB** (vs 2.5GB+ with transformers!)

## 🐛 Troubleshooting

### Docker Desktop not running?
```powershell
# Start Docker Desktop, then try again
```

### Port 8501 already in use?
```powershell
docker run -p 8502:8501 news-sentiment-app
# Then open: http://localhost:8502
```

### Want to see logs?
```powershell
docker logs -f news-sentiment-app
```

## 🎉 Features

✅ Real-time news fetching
✅ Sentiment analysis (Positive/Negative)
✅ PySpark structured streaming
✅ Interactive Streamlit UI
✅ Auto-refresh dashboard
✅ Sentiment distribution charts
✅ Source statistics
✅ Lightweight & fast!

## 📝 Notes

- First build takes 5-10 minutes (one time only)
- Subsequent runs are instant
- Dashboard auto-refreshes every 5 seconds
- Fetches news every 15 seconds in background
