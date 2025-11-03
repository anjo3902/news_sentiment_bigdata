# News Sentiment Analysis Dashboard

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
