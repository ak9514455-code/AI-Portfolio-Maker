# Portfolio Maker AI

An AI-powered portfolio generator with a React frontend and Node.js backend.

## ✅ What Was Fixed

1. **Backend Issue**: Changed from ES modules to CommonJS to fix startup errors
   - Removed `"type": "module"` from package.json
   - Changed `import` to `require()` statements
   - Removed unnecessary dependencies

2. **Port Configuration**: Changed backend from port 5000 to **5001** to avoid conflicts
   - Updated backend to listen on port 5001
   - Updated frontend proxy to point to port 5001

3. **Dependencies**: Simplified backend to use only built-in Node.js modules
   - No external dependencies needed for the backend
   - Frontend still uses React, Vite, and other npm packages

## 🚀 Quick Start

### Option 1: Using the Batch File (Windows)
```bash
# Double-click start.bat in the project root
# This will automatically start both servers
```

### Option 2: Manual Start

**Terminal 1 - Backend:**
```bash
cd backend
node index.js
# Backend will run on http://localhost:5001
```

**Terminal 2 - Frontend:**
```bash
cd frontend
npm install    # If you haven't already
npm run dev
# Frontend will run on http://localhost:3000
```

## 📦 Installation (First Time Only)

```bash
# Install frontend dependencies
cd frontend
npm install

# Backend has no dependencies, so nothing needed there
```

## 🌐 Access the Application

Once both servers are running:
- **Frontend**: Open http://localhost:3000 in your browser
- **Backend API**: http://localhost:5001 (health check: /health)

## 📋 API Endpoints

### POST /generate-portfolio
Generate a new portfolio from user input.

**Request:**
```json
{
  "name": "John Doe",
  "bio": "Your bio description"
}
```

**Response:**
```json
{
  "name": "John Doe",
  "title": "Professional Developer",
  "bio": "Your bio description",
  "projects": [...],
  "skills": [...]
}
```

### GET /health
Health check endpoint.

**Response:**
```json
{
  "status": "OK"
}
```

## 🔧 Technical Stack

**Backend:**
- Node.js 24.14.0+
- No external dependencies (uses only built-in modules)
- Handles CORS and JSON parsing

**Frontend:**
- React 18.2.0
- Vite 4.4.0+
- TypeScript 5.1.0
- Axios for API calls

## 💡 Features

- ✅ Simple form-based portfolio input
- ✅ Mock data generation (ready for AI integration)
- ✅ Responsive design
- ✅ Real-time preview
- ✅ Automatic proxy to backend

## 🐛 Troubleshooting

**Port 5000/5001 already in use?**
```bash
taskkill /IM node.exe /F    # Kill all Node processes
# or change PORT env variable
set PORT=5002
node index.js
```

**Frontend not connecting to backend?**
- Confirm backend is running on http://localhost:5001
- Check browser console for errors (F12)
- Verify proxy setting in frontend/vite.config.ts

**npm install issues?**
```bash
# Clean install
cd frontend
rm node_modules package-lock.json        # On Windows: rmdir node_modules /s /q
npm cache clean --force
npm install --legacy-peer-deps            # If needed
```

## 📝 Next Steps

1. Update the backend `index.js` to connect to a real AI service (OpenAI, Claude, etc.)
2. Add authentication/user account management
3. Add portfolio template selection
4. Deploy to a hosting platform

## 📄 File Structure

```
Portfolio maker ai/
├── backend/
│   ├── index.js              # Backend server
│   ├── package.json
│   └── node_modules/
├── frontend/
│   ├── src/
│   │   ├── App.tsx
│   │   ├── components/
│   │   ├── main.tsx
│   │   └── index.css
│   ├── public/
│   │   └── index.html
│   ├── vite.config.ts
│   ├── package.json
│   └── node_modules/
├── start.bat                 # One-click launcher (Windows)
└── README.md
```

## ✨ The App is Now Ready!

Everything is fixed and ready to run. Just use `start.bat` or follow the manual instructions above.
