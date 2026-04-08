# Start development servers
Write-Host "🚀 Starting Portfolio Maker AI..." -ForegroundColor Cyan
Write-Host ""

# Start backend in background
Write-Host "⚙️  Starting backend on port 5001..." -ForegroundColor Yellow
$backendJob = Start-Job -ScriptBlock {
    cd "c:\Users\HP\OneDrive\Desktop\Portfolio maker ai\backend"
    node index.js
} -Name "Backend"

# Small delay to let backend start
Start-Sleep -Seconds 2

# Start frontend
Write-Host "⚙️  Starting frontend on port 3000..." -ForegroundColor Yellow
cd "c:\Users\HP\OneDrive\Desktop\Portfolio maker ai\frontend"
npm run dev

# When done, clean up
Stop-Job -Name "Backend" -Force
