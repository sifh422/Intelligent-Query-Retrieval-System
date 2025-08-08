# 🚀 Intelligent Query–Retrieval System - Deployment Guide

## 📋 **What They're Asking For: Webhook URL**

The hackathon organizers are asking for your **deployed endpoint URL** so they can:
- ✅ **Test your system** with their own queries
- ✅ **Verify functionality** of your `/hackrx/run` endpoint
- ✅ **Evaluate performance** and response times
- ✅ **Check integration** with their evaluation systems

## 🌐 **Your Deployed Endpoint URL**

### **Local Development (for testing):**
```
http://localhost:8000/hackrx/run
```

### **Production Deployment (after deploying):**
```
https://your-app-name.railway.app/hackrx/run
```

## 🔧 **Deployment Platforms**

### **1. Railway (Recommended)**
```bash
# Deploy to Railway
railway login
railway init
railway up
```

**Your webhook URL will be:**
```
https://your-app-name.railway.app/hackrx/run
```

### **2. Heroku**
```bash
# Deploy to Heroku
heroku create your-app-name
git push heroku main
```

**Your webhook URL will be:**
```
https://your-app-name.herokuapp.com/hackrx/run
```

### **3. Render**
```bash
# Deploy to Render
# Connect your GitHub repo to Render
# Set build command: pip install -r requirements.txt
# Set start command: python simple_server.py
```

**Your webhook URL will be:**
```
https://your-app-name.onrender.com/hackrx/run
```

## 📊 **API Endpoint Details**

### **Main Endpoint: `/hackrx/run`**
- **Method**: POST
- **Content-Type**: application/json
- **Authentication**: Bearer token required

### **Request Format:**
```json
{
  "documents": "https://example.com/policy.pdf",
  "questions": [
    "What is the grace period for premium payment?",
    "What is the waiting period for pre-existing diseases?"
  ]
}
```

### **Response Format:**
```json
{
  "answers": [
    "Based on the document, the grace period is 15-30 days...",
    "The waiting period for pre-existing diseases is 2-4 years..."
  ]
}
```

## 🔐 **Authentication**

Your endpoint requires Bearer token authentication:
```
Authorization: Bearer 38729e1fc3f3b2a43bf61b64af6d6536156fb238c4cbc7dc83c6b32bf695a03d
```

## 🧪 **Testing Your Endpoint**

### **Using curl:**
```bash
curl -X POST https://your-app-name.railway.app/hackrx/run \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer 38729e1fc3f3b2a43bf61b64af6d6536156fb238c4cbc7dc83c6b32bf695a03d" \
  -d '{
    "documents": "https://hackrx.blob.core.windows.net/assets/policy.pdf?sv=2023-01-03&st=2025-07-04T09%3A11%3A24Z&se=2027-07-05T09%3A11%3A00Z&sr=b&sp=r&sig=N4a9OU0w0QXO6AOIBiu4bpl7AXvEZogeT%2FjUHNO7HzQ%3D",
    "questions": [
      "What is the grace period for premium payment?",
      "What is the waiting period for pre-existing diseases?"
    ]
  }'
```

### **Using Postman:**
1. **URL**: `https://your-app-name.railway.app/hackrx/run`
2. **Method**: POST
3. **Headers**: 
   - `Content-Type: application/json`
   - `Authorization: Bearer 38729e1fc3f3b2a43bf61b64af6d6536156fb238c4cbc7dc83c6b32bf695a03d`
4. **Body**: JSON with documents and questions

## ✅ **What to Submit to Hackathon**

**Your webhook URL for submission:**
```
https://your-app-name.railway.app/hackrx/run
```

**Additional Information:**
- ✅ **System Name**: Intelligent Query–Retrieval System
- ✅ **Description**: Advanced LLM-powered document analysis and insurance claim processing
- ✅ **Authentication**: Bearer token required
- ✅ **Response Format**: JSON with AI-generated answers
- ✅ **Features**: PDF processing, question answering, claim analysis

## 🎯 **Why They Need This**

1. **Automated Testing**: They can test your system programmatically
2. **Performance Evaluation**: Measure response times and accuracy
3. **Scalability Testing**: Check how your system handles multiple requests
4. **Integration Verification**: Ensure your API works with their evaluation framework
5. **Real-world Validation**: Test with actual insurance documents and queries

## 🚀 **Next Steps**

1. **Deploy your application** to Railway/Heroku/Render
2. **Test your endpoint** with the provided examples
3. **Submit your webhook URL** to the hackathon organizers
4. **Monitor your deployment** for any issues
5. **Prepare for live evaluation** during the hackathon

**Your Intelligent Query–Retrieval System is ready for deployment!** 🎉
