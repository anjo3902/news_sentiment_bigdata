# 📰 News Sentiment Analysis Dashboard

Real-time news sentiment analysis application using **PySpark**, **TextBlob**, and **Streamlit**, fully containerized with **Docker**.

![Python](https://img.shields.io/badge/Python-3.11-blue)
![Docker](https://img.shields.io/badge/Docker-Ready-2496ED)
![PySpark](https://img.shields.io/badge/PySpark-3.5.0-orange)
![Streamlit](https://img.shields.io/badge/Streamlit-1.31.0-red)

## 🚀 Features

- **Real-time News Fetching**: Automatically fetches news articles from GNews API
- **Sentiment Analysis**: Uses TextBlob for fast and accurate sentiment classification
- **Stream Processing**: PySpark Structured Streaming for real-time data processing
- **Interactive Dashboard**: Beautiful Streamlit web interface with live updates
- **Docker Support**: Fully containerized for easy deployment
- **Lightweight**: Fast build times (~5-10 minutes) using optimized dependencies

## 🏗️ Architecture

```
GNews API → PySpark Streaming → Sentiment Analysis (TextBlob) → Streamlit Dashboard
```

## 📁 Project Structure

```
news_sentiment_app/
│
├── app.py                 # Streamlit dashboard application
├── sentiment_analysis.py  # Core sentiment analysis and PySpark streaming
├── requirements.txt       # Python dependencies
├── Dockerfile             # Docker configuration
├── docker-compose.yml     # Docker Compose for easy deployment
├── .env                   # Environment variables (API key)
├── .streamlit/            # Streamlit configuration
│   └── config.toml
└── README.md              # This file
```

## 🛠️ Technologies

- **Python 3.11**: Core programming language
- **PySpark 3.5.0**: Distributed data processing and streaming
- **TextBlob**: Lightweight sentiment analysis
- **Streamlit 1.31.0**: Interactive web dashboard
- **Docker**: Containerization
- **GNews API**: News data source

## 🚀 Quick Start

### Prerequisites
- Docker Desktop installed
- GNews API key ([get free at gnews.io](https://gnews.io/))

### Option 1: Docker Compose (Recommended)

```bash
git clone <your-repo-url>
cd news_sentiment_app
docker-compose up --build
```

Open: **http://localhost:8501**

### Option 2: Docker Commands

```bash
docker build -t news-sentiment-app .
docker run -d -p 8501:8501 --name news-sentiment-dashboard news-sentiment-app
```

Open: **http://localhost:8501**

### Option 3: Windows Batch Files

1. Double-click `build.bat` (5-10 min)
2. Double-click `run.bat`
3. Open: **http://localhost:8501**

## ⚙️ Configuration

Edit `.env` file:
```env
GNEWS_API_KEY=your_api_key_here
```

## 🐳 Docker Commands

```bash
# Build
docker build -t news-sentiment-app .

# Run
docker run -d -p 8501:8501 --name news-sentiment-dashboard news-sentiment-app

# Logs
docker logs news-sentiment-dashboard

# Stop
docker stop news-sentiment-dashboard

# Remove
docker rm news-sentiment-dashboard
```

## 📊 How It Works

1. Fetches news articles from GNews API every 15 seconds
2. Analyzes sentiment using TextBlob
3. Processes data with PySpark Streaming
4. Displays results on Streamlit dashboard
5. Auto-refreshes every 5 seconds

## 🎯 Usage

1. Start the container
2. Open http://localhost:8501
3. Click "Start Analysis" in sidebar
4. Watch live sentiment analysis!

## 🐛 Troubleshooting

**Port already in use:**
```bash
docker run -d -p 8502:8501 news-sentiment-app
# Open: http://localhost:8502
```

**View logs:**
```bash
docker logs news-sentiment-dashboard
```

## 📈 Performance

- Build Time: 5-10 minutes (first time)
- Startup: 10-15 seconds
- Memory: ~500MB-1GB
- Sentiment Analysis: ~50-100ms/article

## 🤝 Contributing

Pull requests are welcome!

## 📄 License

MIT License

## 🙏 Acknowledgments

- GNews API
- TextBlob
- Apache Spark
- Streamlit

---

⭐ **Star this repo if you find it helpful!** ⭐
