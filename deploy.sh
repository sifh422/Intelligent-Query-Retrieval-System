#!/bin/bash

echo "🚀 HackRx 6.0 - Bajaj Finserv Hackathon Deployment"
echo "=================================================="

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install Git first."
    exit 1
fi

# Check if files exist
if [ ! -f "simple_server.py" ]; then
    echo "❌ simple_server.py not found. Please run this script from the project directory."
    exit 1
fi

if [ ! -f "requirements.txt" ]; then
    echo "❌ requirements.txt not found. Please run this script from the project directory."
    exit 1
fi

echo "✅ All required files found!"

# Create .gitignore if it doesn't exist
if [ ! -f ".gitignore" ]; then
    echo "📝 Creating .gitignore..."
    cat > .gitignore << EOF
__pycache__/
*.pyc
*.pyo
*.pyd
.Python
env/
venv/
.venv/
pip-log.txt
pip-delete-this-directory.txt
.tox/
.coverage
.coverage.*
.cache
nosetests.xml
coverage.xml
*.cover
*.log
.git
.mypy_cache
.pytest_cache
.hypothesis
.env
.venv
env/
venv/
ENV/
env.bak/
venv.bak/
EOF
fi

# Initialize git if not already done
if [ ! -d ".git" ]; then
    echo "📦 Initializing Git repository..."
    git init
    git add .
    git commit -m "Initial commit - HackRx 6.0 Bajaj Finserv Hackathon"
fi

echo ""
echo "🎯 Choose your deployment platform:"
echo "1. Railway (Recommended - Easiest)"
echo "2. Render (Alternative)"
echo "3. Vercel (Frontend + Backend)"
echo "4. Heroku (Classic)"
echo "5. Manual deployment instructions"
echo ""

read -p "Enter your choice (1-5): " choice

case $choice in
    1)
        echo ""
        echo "🚀 Deploying to Railway..."
        echo ""
        echo "📋 Steps to deploy:"
        echo "1. Go to https://railway.app"
        echo "2. Sign up with GitHub"
        echo "3. Click 'New Project'"
        echo "4. Select 'Deploy from GitHub repo'"
        echo "5. Connect your GitHub account"
        echo "6. Select this repository"
        echo "7. Railway will automatically deploy!"
        echo ""
        echo "🔧 After deployment, set environment variables:"
        echo "- OPENAI_API_KEY: Your OpenAI API key (optional)"
        echo ""
        echo "🌐 Your app will be available at: https://your-app-name.railway.app"
        ;;
    2)
        echo ""
        echo "🚀 Deploying to Render..."
        echo ""
        echo "📋 Steps to deploy:"
        echo "1. Go to https://render.com"
        echo "2. Sign up with GitHub"
        echo "3. Click 'New +' → 'Web Service'"
        echo "4. Connect your GitHub repository"
        echo "5. Configure:"
        echo "   - Name: hackrx-bajaj-finserv"
        echo "   - Environment: Python 3"
        echo "   - Build Command: pip install -r requirements.txt"
        echo "   - Start Command: python simple_server.py"
        echo "6. Click 'Create Web Service'"
        echo ""
        echo "🔧 After deployment, set environment variables:"
        echo "- OPENAI_API_KEY: Your OpenAI API key"
        echo ""
        echo "🌐 Your app will be available at: https://your-app-name.onrender.com"
        ;;
    3)
        echo ""
        echo "🚀 Deploying to Vercel..."
        echo ""
        echo "📋 Steps to deploy:"
        echo "1. Go to https://vercel.com"
        echo "2. Sign up with GitHub"
        echo "3. Import your repository"
        echo "4. Configure build settings:"
        echo "   - Framework Preset: Other"
        echo "   - Build Command: pip install -r requirements.txt"
        echo "   - Output Directory: ."
        echo "5. Deploy!"
        echo ""
        echo "🌐 Your app will be available at: https://your-app-name.vercel.app"
        ;;
    4)
        echo ""
        echo "🚀 Deploying to Heroku..."
        echo ""
        echo "📋 Steps to deploy:"
        echo "1. Install Heroku CLI from https://devcenter.heroku.com/articles/heroku-cli"
        echo "2. Run these commands:"
        echo "   heroku login"
        echo "   heroku create your-app-name"
        echo "   heroku buildpacks:set heroku/python"
        echo "   heroku config:set OPENAI_API_KEY=your-api-key"
        echo "   git push heroku main"
        echo ""
        echo "🌐 Your app will be available at: https://your-app-name.herokuapp.com"
        ;;
    5)
        echo ""
        echo "📖 Manual deployment instructions:"
        echo ""
        echo "1. Push your code to GitHub:"
        echo "   git add ."
        echo "   git commit -m 'Deploy hackathon solution'"
        echo "   git push origin main"
        echo ""
        echo "2. Choose a platform from the options above"
        echo "3. Follow the platform-specific instructions"
        echo "4. Set environment variables if needed"
        echo "5. Test your deployment"
        echo ""
        echo "📚 See DEPLOYMENT_GUIDE.md for detailed instructions"
        ;;
    *)
        echo "❌ Invalid choice. Please run the script again."
        exit 1
        ;;
esac

echo ""
echo "🎉 Deployment instructions completed!"
echo ""
echo "📊 After deployment, test your endpoints:"
echo "- Health check: https://your-app-url/health"
echo "- API docs: https://your-app-url/docs"
echo "- Test claim: Use the test script with your new URL"
echo ""
echo "🔗 Share your live demo URL with everyone!"
echo ""
echo "📞 Need help? Check the logs in your deployment platform dashboard."
