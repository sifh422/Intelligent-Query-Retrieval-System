import os
from dotenv import load_dotenv

load_dotenv()

# OpenAI Configuration
OPENAI_API_KEY = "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"

# Pinecone Configuration
PINECONE_API_KEY = "pcsk_6f8j7E_KodsgeTMXxQw1j9EqStjDu1wkeMdoVtwjaakuY1GfUTaC8ySorjYPfUCVFjic7w"
PINECONE_ENVIRONMENT = "us-east-1"
PINECONE_INDEX_NAME = "hackrx-documents"

# Database Configuration
DATABASE_URL = os.getenv("DATABASE_URL", "postgresql://user:password@localhost:5432/hackrx_db")

# API Configuration
SECRET_KEY = "your-secret-key-here-hackrx-2024"
ALGORITHM = "HS256"
ACCESS_TOKEN_EXPIRE_MINUTES = 30

# HackRx API Configuration
HACKRX_API_TOKEN = "38729e1fc3f3b2a43bf61b64af6d6536156fb238c4cbc7dc83c6b32bf695a03d"

# Server Configuration
HOST = "0.0.0.0"
PORT = 8000

# Document Processing Configuration
CHUNK_SIZE = 1000
CHUNK_OVERLAP = 200
MAX_FILE_SIZE = 50 * 1024 * 1024  # 50MB

# LLM Configuration
MODEL_NAME = "gpt-4"
TEMPERATURE = 0.1
MAX_TOKENS = 2000

