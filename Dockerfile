# Use Python 3.11 slim image as base (better compatibility)
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install system dependencies required for PySpark
RUN apt-get update && apt-get install -y --no-install-recommends \
    openjdk-21-jdk-headless \
    procps \
    curl \
    wget \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Set Java environment variables for PySpark
ENV JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
ENV PATH="${JAVA_HOME}/bin:${PATH}"
ENV PYSPARK_PYTHON=python3
ENV PYSPARK_DRIVER_PYTHON=python3

# Copy requirements first to leverage Docker cache
COPY requirements.txt .

# Upgrade pip and install dependencies (LIGHTWEIGHT VERSION)
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# Download TextBlob corpora
RUN python3 -m textblob.download_corpora

# Copy application files
COPY sentiment_analysis.py .
COPY app.py .
COPY .env* ./
COPY .streamlit ./streamlit

# Create necessary directories
RUN mkdir -p news_batches pred_output pred_checkpoint

# Expose Streamlit port
EXPOSE 8501

# Health check
HEALTHCHECK CMD curl --fail http://localhost:8501/_stcore/health || exit 1

# Set environment variables for Streamlit
ENV STREAMLIT_SERVER_PORT=8501
ENV STREAMLIT_SERVER_ADDRESS=0.0.0.0
ENV STREAMLIT_SERVER_HEADLESS=true
ENV STREAMLIT_BROWSER_GATHER_USAGE_STATS=false

# Run the Streamlit app
CMD echo "==================================================" && \
    echo "📰 News Sentiment Dashboard" && \
    echo "==================================================" && \
    echo "" && \
    echo "✅ Container URL (internal): http://0.0.0.0:8501" && \
    echo "🌐 Browser URL (use this):   http://localhost:8501" && \
    echo "" && \
    echo "==================================================" && \
    streamlit run app.py --server.port=8501 --server.address=0.0.0.0
