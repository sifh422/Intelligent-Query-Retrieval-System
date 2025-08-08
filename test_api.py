#!/usr/bin/env python3
"""
Test script for HackRx API
"""

import requests
import json

def test_api():
    """Test the HackRx API endpoint"""
    
    # Test URL
    url = "http://localhost:8000/hackrx/run"
    
    # Test data
    data = {
        "documents": "https://hackrx.blob.core.windows.net/assets/policy.pdf?sv=2023-01-03&st=2025-07-04T09%3A11%3A24Z&se=2027-07-05T09%3A11%3A00Z&sr=b&sp=r&sig=N4a9OU0w0QXO6AOIBiu4bpl7AXvEZogeT%2FjUHNO7HzQ%3D",
        "questions": [
            "What is the grace period for premium payment?",
            "What is the waiting period for pre-existing diseases?"
        ]
    }
    
    headers = {
        "Content-Type": "application/json"
    }
    
    try:
        print("🧪 Testing HackRx API...")
        print(f"📡 Making request to: {url}")
        print(f"📄 Document URL: {data['documents']}")
        print(f"❓ Questions: {data['questions']}")
        print("-" * 50)
        
        response = requests.post(url, json=data, headers=headers, timeout=30)
        
        print(f"📊 Response Status: {response.status_code}")
        print(f"📋 Response Headers: {dict(response.headers)}")
        
        if response.status_code == 200:
            result = response.json()
            print("✅ API call successful!")
            print(f"📝 Answers: {result['answers']}")
        else:
            print(f"❌ API call failed with status {response.status_code}")
            print(f"📄 Response: {response.text}")
            
    except requests.exceptions.ConnectionError:
        print("❌ Connection Error: Could not connect to the server")
        print("💡 Make sure the backend server is running on port 8000")
    except requests.exceptions.Timeout:
        print("❌ Timeout Error: Request timed out")
    except Exception as e:
        print(f"❌ Error: {str(e)}")

if __name__ == "__main__":
    test_api()

