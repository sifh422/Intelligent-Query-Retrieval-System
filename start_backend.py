#!/usr/bin/env python3
"""
HackRx 6.0 - Backend Startup Script
"""

import asyncio
import logging
import sys
import os
from pathlib import Path

# Add the current directory to Python path
sys.path.insert(0, str(Path(__file__).parent))

import uvicorn
from app.main import app
from config import HOST, PORT

# Configure logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s'
)

logger = logging.getLogger(__name__)

def main():
    """Start the FastAPI server"""
    try:
        logger.info("=" * 60)
        logger.info("🚀 HackRx 6.0 - Intelligent Query-Retrieval System")
        logger.info("=" * 60)
        logger.info(f"Starting server on {HOST}:{PORT}")
        logger.info(f"API Documentation: http://{HOST}:{PORT}/docs")
        logger.info(f"Health Check: http://{HOST}:{PORT}/health")
        logger.info(f"Main Endpoint: http://{HOST}:{PORT}/hackrx/run")
        logger.info("=" * 60)
        
        # Start the server
        uvicorn.run(
            "app.main:app",
            host=HOST,
            port=PORT,
            reload=True,
            log_level="info",
            access_log=True
        )
        
    except KeyboardInterrupt:
        logger.info("\n🛑 Server shutdown requested by user")
    except Exception as e:
        logger.error(f"❌ Failed to start server: {str(e)}")
        sys.exit(1)

if __name__ == "__main__":
    main()

