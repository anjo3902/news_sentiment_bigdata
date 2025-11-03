# 📰 News Sentiment Analysis Dashboard

Real-time news sentiment analysis using **PySpark**, **TextBlob**, and **Streamlit**, containerized with **Docker**.

![Python](https://img.shields.io/badge/Python-3.11-blue)
![Docker](https://img.shields.io/badge/Docker-Ready-2496ED)
![PySpark](https://img.shields.io/badge/PySpark-3.5.0-orange)
![Streamlit](https://img.shields.io/badge/Streamlit-1.31.0-red)

## 🚀 Features

- 📰 **Real-time News Fetching** from GNews API
- 🤖 **Sentiment Analysis** using TextBlob
- ⚡ **Stream Processing** with PySpark
- 📊 **Interactive Dashboard** with Streamlit
- 🐳 **Docker Support** for easy deployment
- ⚡ **Lightweight** - Fast build times (~10 minutes)

## 🏗️ Architecture

```
GNews API → PySpark Streaming → Sentiment Analysis → Streamlit Dashboard
```

## 📁 Project Structure

```
news_sentiment_app/
├── app.py                 # Streamlit dashboard
├── sentiment_analysis.py  # PySpark + sentiment logic
├── requirements.txt       # Python dependencies
├── Dockerfile             # Docker configuration
├── docker-compose.yml     # Docker Compose setup
├── .env                   # API key (not in repo)
├── .streamlit/            # Streamlit config
│   └── config.toml
├── build.bat              # Windows build script
├── run.bat                # Windows run script
└── README.md              # This file
```

## 🛠️ Tech Stack

| Technology | Version | Purpose |
|------------|---------|---------|
| Python | 3.11 | Core language |
| PySpark | 3.5.0 | Stream processing |
| TextBlob | 0.17.1 | Sentiment analysis |
| Streamlit | 1.31.0 | Web dashboard |
| Docker | Latest | Containerization |

## 🚀 Quick Start

### Prerequisites
- Docker Desktop
- GNews API key ([get free at gnews.io](https://gnews.io/))

### 1️⃣ Clone Repository
```bash
git clone https://github.com/anjo3902/news_sentiment_bigdata.git
cd news_sentiment_bigdata
```

### 2️⃣ Configure API Key
Create `.env` file:
```env
GNEWS_API_KEY=your_api_key_here
```

### 3️⃣ Run with Docker Compose (Easiest)
```bash
docker-compose up --build
```

**OR** use individual Docker commands:
```bash
docker build -t news-sentiment-app .
docker run -d -p 8501:8501 --name news-sentiment news-sentiment-app
```

**OR** on Windows, double-click:
1. `build.bat` (builds container)
2. `run.bat` (starts dashboard)

### 4️⃣ Access Dashboard
Open browser: **http://localhost:8501**

## 📊 How It Works

1. **Fetch** - Retrieves news articles from GNews API every 15 seconds
2. **Analyze** - Classifies sentiment (Positive/Negative) using TextBlob
3. **Stream** - Processes data in real-time with PySpark
4. **Display** - Shows results on interactive Streamlit dashboard
5. **Refresh** - Auto-updates every 5 seconds

## 🎮 Using the Dashboard

1. Open http://localhost:8501
2. Click **"Start Analysis"** in sidebar
3. View live updates:
   - 📈 Sentiment metrics
   - 📊 Distribution charts
   - 📋 News articles with labels
   - 📰 Source statistics

## 🐳 Docker Commands

```bash
# Build image
docker build -t news-sentiment-app .

# Run container
docker run -d -p 8501:8501 --name news-sentiment news-sentiment-app

# View logs
docker logs news-sentiment

# Stop container
docker stop news-sentiment

# Remove container
docker rm news-sentiment

# View running containers
docker ps
```

## ⚙️ Configuration

### API Settings
Edit `.env`:
```env
GNEWS_API_KEY=your_key_here
```

### Sentiment Analysis
Edit `sentiment_analysis.py`:
- `num_batches`: Number of news batches (default: 5)
- `sleep_seconds`: Interval between batches (default: 15s)
- `max_results`: Articles per batch (default: 5-10)

### Dashboard Settings
Edit `app.py`:
- Refresh interval (default: 5 seconds)
- Display options
- Chart types

## 🐛 Troubleshooting

**Port 8501 already in use:**
```bash
docker run -d -p 8502:8501 news-sentiment-app
# Then open: http://localhost:8502
```

**Container stops immediately:**
```bash
docker logs news-sentiment
```

**Memory issues:**
- Increase Docker memory to 4GB in Docker Desktop settings

**Build takes long:**
- First build: ~10 minutes (normal)
- Subsequent builds: instant (cached)

## 📈 Performance

- **Build Time**: 10 minutes (first time only)
- **Startup Time**: 10-15 seconds
- **Memory Usage**: ~500MB-1GB
- **Sentiment Speed**: 50-100ms per article

## 🌐 Deployment Options

Since this app uses PySpark (requires Java), it **cannot** be deployed on Streamlit Cloud.

### Recommended Platforms:

1. **Render.com** (Free tier)
   - Full Docker support
   - Easy GitHub integration
   - [Deploy Guide](https://render.com/docs/deploy-docker)

2. **Railway.app** ($5 credit)
   - Automatic deployment
   - One-click setup

3. **Google Cloud Run** (Pay-as-you-go)
   - Production-ready
   - Auto-scaling

4. **AWS ECS** (Pay-as-you-go)
   - Enterprise-grade

## 🤝 Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open Pull Request

## 📝 API Rate Limits

GNews API free tier:
- 100 requests/day
- Adjust fetch intervals in `sentiment_analysis.py` if needed

## 📄 License

This project is open source and available under the MIT License.

## 👤 Author

**Anjo Jaison**
- GitHub: [@anjo3902](https://github.com/anjo3902)
- Repository: [news_sentiment_bigdata](https://github.com/anjo3902/news_sentiment_bigdata)

## 🙏 Acknowledgments

- [GNews API](https://gnews.io/) - News data provider
- [TextBlob](https://textblob.readthedocs.io/) - Sentiment analysis
- [Apache Spark](https://spark.apache.org/) - Stream processing
- [Streamlit](https://streamlit.io/) - Dashboard framework

---

⭐ **If you find this project helpful, please star the repository!** ⭐

## 📞 Support

For issues and questions, please [open an issue](https://github.com/anjo3902/news_sentiment_bigdata/issues) on GitHub.

Real-time news sentiment analysis application using PySpark, Transformers, and Streamlit, containerized with Docker.

## 🚀 Features

- **Real-time News Fetching**: Fetches news articles from GNews API
- **Sentiment Analysis**: Uses pre-trained DistilBERT model for sentiment classification
- **Streaming Processing**: PySpark Structured Streaming for data processing
- **Interactive Dashboard**: Streamlit-based web interface with real-time updates
- **Docker Support**: Fully containerized for easy deployment

## 📁 Project Structure

```
news_sentiment_app/
│
├── app.py                 # Streamlit dashboard application
├── sentiment_analysis.py  # Core sentiment analysis and data processing
├── requirements.txt       # Python dependencies
├── Dockerfile             # Docker configuration
├── .dockerignore          # Docker ignore patterns
├── .env                   # Environment variables (API keys)
└── README.md              # This file
```

## 🔧 Prerequisites

- Docker installed on your system
- GNews API key (get it free at https://gnews.io/)

## 🐳 Docker Usage

### Build the Docker Image

```bash
cd news_sentiment_app
docker build -t news-sentiment-app .
```

### Run the Container

```bash
docker run -p 8501:8501 --name news-sentiment news-sentiment-app
```

### Run with Custom API Key

```bash
docker run -p 8501:8501 -e GNEWS_API_KEY=your_api_key_here --name news-sentiment news-sentiment-app
```

### Access the Dashboard

Open your browser and navigate to:
```
http://localhost:8501
```

## 💻 Local Development (Without Docker)

### Install Dependencies

```bash
pip install -r requirements.txt
```

### Set Up Environment Variables

Create a `.env` file:
```
GNEWS_API_KEY=your_api_key_here
```

### Run the Application

```bash
streamlit run app.py
```

## 📊 How It Works

1. **News Fetching**: The application fetches news articles from GNews API
2. **Sentiment Analysis**: Each article title is analyzed using a pre-trained transformer model
3. **Streaming Processing**: PySpark processes the data in streaming batches
4. **Visualization**: Streamlit displays real-time sentiment analysis results

## 🎮 Using the Dashboard

1. Click "🚀 Start Analysis" in the sidebar to begin
2. The system will fetch news articles and analyze their sentiment
3. View real-time updates on the dashboard:
   - Sentiment distribution charts
   - Article listings with sentiment labels
   - Source statistics
   - Overall sentiment metrics

## 🔧 Configuration

### Adjust Streaming Parameters

Edit `sentiment_analysis.py`:
- `num_batches`: Number of news batches to fetch
- `sleep_seconds`: Interval between batches
- `max_results`: Articles per batch

### Customize Streamlit Settings

Edit `app.py`:
- Refresh interval
- Display options
- Chart configurations

## 🛠️ Troubleshooting

### Container won't start
- Check if port 8501 is available
- Verify Docker is running
- Check container logs: `docker logs news-sentiment`

### No articles showing
- Verify your API key is valid
- Check your internet connection
- Review API rate limits

### Memory issues
- Increase Docker memory allocation
- Reduce batch sizes in `sentiment_analysis.py`

## 📝 Docker Commands Cheat Sheet

```bash
# Build image
docker build -t news-sentiment-app .

# Run container
docker run -p 8501:8501 news-sentiment-app

# Run in detached mode
docker run -d -p 8501:8501 --name news-sentiment news-sentiment-app

# Stop container
docker stop news-sentiment

# Remove container
docker rm news-sentiment

# View logs
docker logs news-sentiment

# Execute command in container
docker exec -it news-sentiment bash

# Remove image
docker rmi news-sentiment-app
```

## 🌐 Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `GNEWS_API_KEY` | Your GNews API key | Required |
| `STREAMLIT_SERVER_PORT` | Streamlit server port | 8501 |
| `STREAMLIT_SERVER_ADDRESS` | Server address | 0.0.0.0 |

## 📄 License

This project is open source and available for educational purposes.

## 🤝 Contributing

Feel free to fork, improve, and submit pull requests!

## 📧 Support

For issues and questions, please open an issue in the repository.
