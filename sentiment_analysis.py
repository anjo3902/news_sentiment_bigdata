"""
Sentiment Analysis Module
Handles news fetching and sentiment prediction using TextBlob (Lightweight & Fast)
"""
import os
import requests
import pandas as pd
from textblob import TextBlob
from pyspark.sql import SparkSession
from pyspark.sql.types import StructType, StringType, IntegerType
import threading
import time
import shutil


class NewsSentimentAnalyzer:
    def __init__(self, api_key):
        """Initialize the sentiment analyzer with API key"""
        self.api_key = api_key
        self.spark = None
        self.streaming_query = None
        
        # Directory setup
        self.batch_dir = "news_batches"
        self.output_dir = "pred_output"
        self.checkpoint_dir = "pred_checkpoint"
        
        self._setup_directories()
        self._initialize_spark()
        print("✅ Sentiment analyzer initialized with TextBlob (Lightweight)!")
    
    def _setup_directories(self):
        """Create necessary directories for data processing"""
        for d in [self.batch_dir, self.output_dir, self.checkpoint_dir]:
            if os.path.exists(d):
                shutil.rmtree(d)
            os.makedirs(d, exist_ok=True)
    
    def _initialize_spark(self):
        """Initialize Spark session"""
        self.spark = SparkSession.builder \
            .appName("NewsSentiment") \
            .config("spark.driver.memory", "2g") \
            .getOrCreate()
        
        # Set log level to reduce verbosity
        self.spark.sparkContext.setLogLevel("WARN")
    
    def fetch_news(self, query='technology', language='en', max_results=5):
        """
        Fetch news articles from GNews API
        
        Args:
            query: Search query
            language: Language code
            max_results: Maximum number of results
            
        Returns:
            DataFrame with news articles
        """
        url = f"https://gnews.io/api/v4/search?q={query}&lang={language}&max={max_results}&token={self.api_key}"
        
        try:
            response = requests.get(url, timeout=10)
            if response.status_code == 200:
                articles = response.json().get('articles', [])
                data = [
                    (
                        a.get('title', ''),
                        a.get('description', ''),
                        a.get('source', {}).get('name', ''),
                        a.get('publishedAt', ''),
                        a.get('url', '')
                    )
                    for a in articles
                ]
                df = pd.DataFrame(
                    data,
                    columns=['title', 'description', 'source', 'publishedAt', 'url']
                )
                return df
            else:
                print(f"Error fetching news: {response.status_code}")
                return pd.DataFrame()
        except Exception as e:
            print(f"Exception while fetching news: {e}")
            return pd.DataFrame()
    
    def get_sentiment(self, title):
        """
        Get sentiment prediction for a news title using TextBlob (Fast & Accurate)
        
        Args:
            title: News article title
            
        Returns:
            1 for positive, 0 for negative
        """
        try:
            if not title or len(title.strip()) == 0:
                return 0
            
            # Use TextBlob for sentiment analysis
            analysis = TextBlob(title)
            # polarity ranges from -1 (negative) to 1 (positive)
            # Return 1 if positive (>0), 0 if negative (<=0)
            return 1 if analysis.sentiment.polarity > 0 else 0
        except Exception as e:
            print(f"Error in sentiment analysis: {e}")
            return 0
    
    def process_initial_batch(self):
        """Fetch and process initial batch of news"""
        print("Fetching initial news batch...")
        news_df = self.fetch_news(max_results=10)
        
        if not news_df.empty:
            print(f"Processing {len(news_df)} articles...")
            news_df['label'] = news_df['title'].apply(self.get_sentiment)
            
            # Save to Spark DataFrame and then to CSV
            sdf = self.spark.createDataFrame(news_df)
            sdf.toPandas().to_csv(f"{self.batch_dir}/batch_0.csv", index=False)
            print("Initial batch processed and saved!")
            return True
        else:
            print("No articles fetched in initial batch")
            return False
    
    def simulate_news_stream(self, num_batches=5, sleep_seconds=15):
        """
        Simulate streaming news by fetching batches periodically
        
        Args:
            num_batches: Number of batches to fetch
            sleep_seconds: Seconds to wait between batches
        """
        for i in range(1, num_batches + 1):
            print(f"Fetching batch {i}/{num_batches}...")
            news_df_stream = self.fetch_news(max_results=5)
            
            if not news_df_stream.empty:
                news_df_stream['label'] = news_df_stream['title'].apply(self.get_sentiment)
                news_df_stream.to_csv(f"{self.batch_dir}/batch_{i}.csv", index=False)
                print(f"Batch {i} saved successfully!")
            else:
                print(f"Batch {i} was empty, skipping...")
            
            if i < num_batches:
                print(f"Waiting {sleep_seconds} seconds before next batch...")
                time.sleep(sleep_seconds)
        
        print("Streaming simulation completed!")
    
    def start_streaming(self):
        """Start Spark structured streaming and background news fetching"""
        # Define schema for streaming
        schema = StructType() \
            .add("title", StringType(), True) \
            .add("description", StringType(), True) \
            .add("source", StringType(), True) \
            .add("publishedAt", StringType(), True) \
            .add("url", StringType(), True) \
            .add("label", IntegerType(), True)
        
        # Create streaming DataFrame
        streaming_df = self.spark.readStream \
            .option("maxFilesPerTrigger", 1) \
            .schema(schema) \
            .csv(self.batch_dir)
        
        # Select relevant columns
        pred_df = streaming_df.select("title", "source", "label")
        
        # Start streaming query
        self.streaming_query = pred_df.writeStream \
            .outputMode("append") \
            .format("csv") \
            .option("path", self.output_dir) \
            .option("checkpointLocation", self.checkpoint_dir) \
            .option("header", "true") \
            .start()
        
        print("Streaming query started!")
        
        # Start background thread to simulate news streaming
        streaming_thread = threading.Thread(
            target=self.simulate_news_stream,
            kwargs={"num_batches": 5, "sleep_seconds": 15}
        )
        streaming_thread.daemon = True
        streaming_thread.start()
        
        return self.streaming_query
    
    def stop_streaming(self):
        """Stop the streaming query"""
        if self.streaming_query:
            self.streaming_query.stop()
            print("Streaming query stopped!")
    
    def cleanup(self):
        """Clean up resources"""
        self.stop_streaming()
        if self.spark:
            self.spark.stop()
