"""
Real-Time News Sentiment Dashboard
Streamlit application for visualizing news sentiment analysis
"""
import streamlit as st
import pandas as pd
import time
import glob
import os
from sentiment_analysis import NewsSentimentAnalyzer
from dotenv import load_dotenv
import threading

# Load environment variables
load_dotenv()

# Page configuration
st.set_page_config(
    page_title="News Sentiment Dashboard",
    page_icon="📰",
    layout="wide"
)

# Initialize session state
if 'analyzer_started' not in st.session_state:
    st.session_state.analyzer_started = False
if 'analyzer' not in st.session_state:
    st.session_state.analyzer = None


def load_latest_predictions():
    """Load and process predictions from CSV files"""
    files = glob.glob("pred_output/*.csv")
    
    if files:
        try:
            # Read all CSVs and concatenate
            df_list = []
            for f in files:
                try:
                    temp_df = pd.read_csv(f, names=['title', 'source', 'label'], header=0)
                    df_list.append(temp_df)
                except Exception as e:
                    continue
            
            if df_list:
                df = pd.concat(df_list, ignore_index=True)
                
                # Clean the data
                df = df.dropna(subset=['title'])
                df['label'] = pd.to_numeric(df['label'], errors='coerce')
                df = df.dropna(subset=['label'])
                df['label'] = df['label'].astype(int)
                
                # Map sentiment labels
                df['sentiment'] = df['label'].map({0: "Negative", 1: "Positive"})
                
                # Remove duplicates
                df = df.drop_duplicates(subset=['title'], keep='last')
                
                return df
            
        except Exception as e:
            st.error(f"Error loading predictions: {e}")
            return pd.DataFrame()
    
    return pd.DataFrame()


def start_analyzer():
    """Initialize and start the news sentiment analyzer"""
    api_key = os.getenv('GNEWS_API_KEY', 'bcc7305789f59fc33e12fa16e79c2f45')
    
    with st.spinner('Initializing sentiment analyzer...'):
        try:
            analyzer = NewsSentimentAnalyzer(api_key)
            st.session_state.analyzer = analyzer
            
            # Process initial batch
            st.info('Fetching initial news batch...')
            if analyzer.process_initial_batch():
                st.success('Initial batch processed!')
                
                # Start streaming
                st.info('Starting streaming pipeline...')
                analyzer.start_streaming()
                st.session_state.analyzer_started = True
                st.success('✅ Analysis pipeline started successfully!')
            else:
                st.error('Failed to process initial batch')
                
        except Exception as e:
            st.error(f'Error starting analyzer: {e}')


def main():
    """Main application function"""
    st.title("📰 Real-Time News Sentiment Dashboard")
    st.markdown("---")
    
    # Sidebar
    with st.sidebar:
        st.header("⚙️ Control Panel")
        
        if not st.session_state.analyzer_started:
            if st.button("🚀 Start Analysis", type="primary"):
                start_analyzer()
        else:
            st.success("✅ Analysis Running")
            if st.button("🛑 Stop Analysis"):
                if st.session_state.analyzer:
                    st.session_state.analyzer.stop_streaming()
                st.session_state.analyzer_started = False
                st.rerun()
        
        st.markdown("---")
        st.subheader("📊 Dashboard Info")
        st.info("This dashboard displays real-time sentiment analysis of news articles using PySpark and transformers.")
        
        # Refresh settings
        st.markdown("---")
        st.subheader("🔄 Auto-Refresh")
        auto_refresh = st.checkbox("Enable Auto-Refresh", value=True)
        refresh_interval = st.slider("Refresh Interval (seconds)", 3, 30, 5)
    
    # Main content
    col1, col2, col3 = st.columns([2, 1, 1])
    
    with col1:
        st.subheader("📈 Live Sentiment Analysis")
    
    # Load predictions
    df = load_latest_predictions()
    
    if not df.empty:
        with col2:
            positive_count = len(df[df['sentiment'] == 'Positive'])
            st.metric("Positive News", positive_count, delta=None)
        
        with col3:
            negative_count = len(df[df['sentiment'] == 'Negative'])
            st.metric("Negative News", negative_count, delta=None)
        
        # Sentiment distribution
        st.markdown("---")
        col_chart1, col_chart2 = st.columns(2)
        
        with col_chart1:
            st.subheader("📊 Sentiment Distribution")
            sentiment_counts = df['sentiment'].value_counts()
            st.bar_chart(sentiment_counts)
        
        with col_chart2:
            st.subheader("📰 Sources")
            if 'source' in df.columns:
                source_counts = df['source'].value_counts().head(10)
                st.bar_chart(source_counts)
        
        # News articles table
        st.markdown("---")
        st.subheader("📋 Recent News Articles")
        
        # Display options
        display_df = df[['title', 'source', 'sentiment']].copy()
        
        # Add emoji indicators
        display_df['Sentiment'] = display_df['sentiment'].apply(
            lambda x: '🟢 Positive' if x == 'Positive' else '🔴 Negative'
        )
        
        # Display with filtering
        sentiment_filter = st.multiselect(
            "Filter by sentiment:",
            options=['Positive', 'Negative'],
            default=['Positive', 'Negative']
        )
        
        filtered_df = display_df[display_df['sentiment'].isin(sentiment_filter)]
        
        st.dataframe(
            filtered_df[['title', 'source', 'Sentiment']],
            use_container_width=True,
            height=400
        )
        
        # Statistics
        st.markdown("---")
        st.subheader("📈 Statistics")
        col_stat1, col_stat2, col_stat3, col_stat4 = st.columns(4)
        
        with col_stat1:
            st.metric("Total Articles", len(df))
        
        with col_stat2:
            positive_pct = (positive_count / len(df) * 100) if len(df) > 0 else 0
            st.metric("Positive %", f"{positive_pct:.1f}%")
        
        with col_stat3:
            negative_pct = (negative_count / len(df) * 100) if len(df) > 0 else 0
            st.metric("Negative %", f"{negative_pct:.1f}%")
        
        with col_stat4:
            unique_sources = df['source'].nunique() if 'source' in df.columns else 0
            st.metric("Unique Sources", unique_sources)
        
    else:
        st.warning("⏳ Waiting for real-time predictions...")
        st.info("Click 'Start Analysis' in the sidebar to begin fetching and analyzing news articles.")
    
    # Auto-refresh
    if auto_refresh and st.session_state.analyzer_started:
        time.sleep(refresh_interval)
        st.rerun()


if __name__ == "__main__":
    main()
