@echo off
echo ============================================================
echo 🚀 HackRx 6.0 - Frontend Development Server
echo ============================================================

cd frontend

echo 📦 Installing dependencies...
call npm install

echo 🔧 Starting React development server...
echo Frontend will be available at: http://localhost:3000
echo ============================================================

call npm start

