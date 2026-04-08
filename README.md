# Portfolio Maker AI

An AI-powered web application that helps you create stunning, personalized portfolios in minutes.

## Features

✨ **AI-Generated Content** - Describe your experience and let AI create professional portfolio content  
🎨 **Modern Design** - Beautiful, responsive UI with gradient styling  
📝 **Auto-write Descriptions** - Get well-crafted project and skill descriptions  
💡 **Smart Suggestions** - Receive optimization tips for your portfolio  
⚡ **Real-time Preview** - See your portfolio update instantly  

## Tech Stack

### Frontend
- **React 18** with TypeScript
- **Vite** for fast development and building
- **Axios** for API calls
- **Modern CSS** with responsive design

### Backend
- **Express.js** with TypeScript
- **OpenAI API** for AI-powered content generation
- **CORS** enabled for frontend communication
- **Node.js** runtime

## Project Structure

```
portfolio-maker-ai/
├── frontend/                 # React web application
│   ├── src/
│   │   ├── components/      # React components
│   │   ├── App.tsx          # Main app component
│   │   ├── index.css        # Global styles
│   │   └── main.tsx         # Entry point
│   ├── public/              # Static assets
│   ├── vite.config.ts       # Vite configuration
│   └── package.json
├── backend/                  # Express API server
│   ├── src/
│   │   ├── services/        # Business logic
│   │   └── index.ts         # Server entry point
│   ├── .env.example         # Environment variables template
│   └── package.json
├── README.md
└── .github/
    └── copilot-instructions.md
```

## Getting Started

### Prerequisites
- Node.js 16+ and npm

### Installation

1. **Clone the repository**
   ```bash
   cd portfolio-maker-ai
   ```

2. **Install Frontend Dependencies**
   ```bash
   cd frontend
   npm install
   ```

3. **Install Backend Dependencies**
   ```bash
   cd ../backend
   npm install
   ```

### Configuration

1. **Backend Setup**
   - Copy `.env.example` to `.env` in the backend folder
   - Add your OpenAI API key:
     ```bash
     OPENAI_API_KEY=your_openai_api_key_here
     PORT=5000
     ```

2. **Frontend Setup** (optional)
   - The frontend is configured to proxy requests to `http://localhost:5000`

### Running the Application

1. **Start the Backend Server**
   ```bash
   cd backend
   npm run dev
   ```
   Server runs on http://localhost:5000

2. **Start the Frontend Development Server** (in a new terminal)
   ```bash
   cd frontend
   npm run dev
   ```
   Application opens at http://localhost:3000

## Usage

1. Open http://localhost:3000 in your browser
2. Describe your professional background and experience
3. Click "Generate Portfolio"
4. View your AI-generated portfolio in real-time
5. Download your portfolio or edit it further

## API Endpoints

### `POST /generate-portfolio`
Generates a portfolio based on user input

**Request:**
```json
{
  "prompt": "I'm a full-stack developer with 5 years of experience..."
}
```

**Response:**
```json
{
  "name": "John Doe",
  "title": "Full Stack Developer",
  "bio": "Experienced full-stack developer...",
  "projects": [...],
  "skills": [...]
}
```

### `GET /health`
Health check endpoint

## Building for Production

### Frontend
```bash
cd frontend
npm run build
# Output in frontend/dist
```

### Backend
```bash
cd backend
npm run build
npm start
```

## Environment Variables

### Backend (.env)
- `OPENAI_API_KEY` - Your OpenAI API key (required)
- `PORT` - Server port (default: 5000)
- `NODE_ENV` - Environment (development/production)

## Future Enhancements

- [ ] PDF export functionality
- [ ] Multiple portfolio templates
- [ ] Design customization options
- [ ] User authentication & portfolio storage
- [ ] Portfolio analytics
- [ ] Integration with GitHub for project data
- [ ] Custom domain deployment

## Contributing

Feel free to fork and submit pull requests for any improvements!

## License

MIT

## Support

For issues or questions, please open an issue on GitHub.

---

Made with ❤️ using React, Express, and OpenAI
