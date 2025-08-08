# 🚀 Free Deployment Guide for HackRx 6.0

## Deploy Your Hackathon Solution for Free!

This guide will help you deploy your Bajaj Finserv hackathon solution for free so everyone can access it.

## 📋 Prerequisites

1. **GitHub Account** (free)
2. **OpenAI API Key** (optional - for ChatGPT features)
3. **Railway Account** (free tier available)

## 🎯 Option 1: Railway (Recommended - Easiest)

### Step 1: Prepare Your Code
1. Make sure all files are in your repository
2. The following files should be present:
   - `simple_server.py`
   - `requirements.txt`
   - `railway.json`
   - `Procfile`

### Step 2: Deploy to Railway
1. **Go to [Railway.app](https://railway.app)**
2. **Sign up with GitHub**
3. **Click "New Project"**
4. **Select "Deploy from GitHub repo"**
5. **Connect your GitHub account**
6. **Select your repository**
7. **Railway will automatically detect Python and deploy**

### Step 3: Configure Environment Variables
1. In your Railway project dashboard
2. Go to "Variables" tab
3. Add environment variable:
   - **Key**: `OPENAI_API_KEY`
   - **Value**: Your OpenAI API key (optional)

### Step 4: Get Your Live URL
- Railway will provide a URL like: `https://your-app-name.railway.app`
- Share this URL with everyone!

## 🎯 Option 2: Render (Alternative)

### Step 1: Deploy to Render
1. **Go to [Render.com](https://render.com)**
2. **Sign up with GitHub**
3. **Click "New +" → "Web Service"**
4. **Connect your GitHub repository**
5. **Configure:**
   - **Name**: `hackrx-bajaj-finserv`
   - **Environment**: `Python 3`
   - **Build Command**: `pip install -r requirements.txt`
   - **Start Command**: `python simple_server.py`

### Step 2: Configure Environment Variables
1. In your Render service dashboard
2. Go to "Environment" tab
3. Add environment variable:
   - **Key**: `OPENAI_API_KEY`
   - **Value**: Your OpenAI API key

### Step 3: Deploy
- Click "Create Web Service"
- Render will build and deploy your app
- Get your live URL: `https://your-app-name.onrender.com`

## 🎯 Option 3: Vercel (Frontend + Backend)

### Step 1: Deploy Backend
1. **Go to [Vercel.com](https://vercel.com)**
2. **Sign up with GitHub**
3. **Import your repository**
4. **Configure build settings:**
   - **Framework Preset**: Other
   - **Build Command**: `pip install -r requirements.txt`
   - **Output Directory**: `.`
   - **Install Command**: `pip install -r requirements.txt`

### Step 2: Deploy Frontend
1. **In your repository, create `vercel.json`:**
```json
{
  "version": 2,
  "builds": [
    {
      "src": "simple_server.py",
      "use": "@vercel/python"
    }
  ],
  "routes": [
    {
      "src": "/(.*)",
      "dest": "simple_server.py"
    }
  ]
}
```

## 🎯 Option 4: Heroku (Classic)

### Step 1: Install Heroku CLI
```bash
# Download from: https://devcenter.heroku.com/articles/heroku-cli
```

### Step 2: Deploy
```bash
# Login to Heroku
heroku login

# Create new app
heroku create your-app-name

# Add Python buildpack
heroku buildpacks:set heroku/python

# Set environment variables
heroku config:set OPENAI_API_KEY=your-api-key

# Deploy
git push heroku main
```

## 🔧 Environment Variables

Set these in your deployment platform:

| Variable | Description | Required |
|----------|-------------|----------|
| `OPENAI_API_KEY` | Your OpenAI API key | No (fallback available) |
| `PINECONE_API_KEY` | Your Pinecone API key | No (fallback available) |
| `PORT` | Server port | No (auto-detected) |

## 📱 Frontend Deployment

### Option 1: Vercel (Recommended)
1. **Go to [Vercel.com](https://vercel.com)**
2. **Import your frontend folder**
3. **Deploy automatically**

### Option 2: Netlify
1. **Go to [Netlify.com](https://netlify.com)**
2. **Drag and drop your frontend folder**
3. **Get instant deployment**

### Option 3: GitHub Pages
1. **Push frontend to GitHub**
2. **Go to Settings → Pages**
3. **Select source branch**
4. **Deploy automatically**

## 🌐 Update Frontend URLs

After deploying your backend, update the frontend to use your live URL:

```javascript
// In frontend/src/pages/DocumentAnalyzer.js
const API_BASE_URL = "https://your-app-name.railway.app"; // Update this

// Replace all localhost:8000 with your live URL
```

## 🚀 Quick Deploy Commands

### Railway (Fastest)
```bash
# Install Railway CLI
npm install -g @railway/cli

# Login
railway login

# Deploy
railway up
```

### Render
```bash
# Install Render CLI
curl -sL https://render.com/download-cli/install.sh | bash

# Deploy
render deploy
```

## 📊 Monitoring Your Deployment

### Health Check
- Visit: `https://your-app-url/health`
- Should return: `{"status": "healthy"}`

### API Documentation
- Visit: `https://your-app-url/docs`
- Interactive API documentation

### Test Endpoints
```bash
# Test health
curl https://your-app-url/health

# Test claim analysis
curl -X POST https://your-app-url/api/analyze-claim \
  -H "Content-Type: application/json" \
  -d '{
    "query": "46-year-old male, knee surgery in Pune, 3-month-old insurance policy",
    "document_url": "https://hackrx.blob.core.windows.net/assets/policy.pdf?sv=2023-01-03&st=2025-07-04T09%3A11%3A24Z&se=2027-07-05T09%3A11%3A00Z&sr=b&sp=r&sig=N4a9OU0w0QXO6AOIBiu4bpl7AXvEZogeT%2FjUHNO7HzQ%3D"
  }'
```

## 🎉 Share Your Live Demo

Once deployed, share these URLs:

1. **Backend API**: `https://your-app-url`
2. **API Documentation**: `https://your-app-url/docs`
3. **Health Check**: `https://your-app-url/health`
4. **Frontend**: `https://your-frontend-url`

## 🔧 Troubleshooting

### Common Issues:

1. **Build Fails**
   - Check `requirements.txt` is complete
   - Ensure Python version compatibility

2. **API Key Issues**
   - Set environment variables correctly
   - Check API key validity

3. **CORS Errors**
   - Backend already has CORS configured
   - Check frontend URL in backend CORS settings

4. **Port Issues**
   - Railway/Render auto-detect PORT
   - Heroku uses PORT environment variable

## 🏆 Success Checklist

- ✅ Backend deployed and accessible
- ✅ Frontend deployed and connected to backend
- ✅ Health check endpoint working
- ✅ API documentation accessible
- ✅ Sample queries working
- ✅ Environment variables configured
- ✅ CORS issues resolved

## 📞 Support

If you encounter issues:
1. Check deployment platform logs
2. Verify environment variables
3. Test endpoints individually
4. Check GitHub repository for updates

---

**🎉 Your hackathon solution is now live and accessible to everyone!**
