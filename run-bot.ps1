# Run the Linden Cafe Bot locally

Write-Host "Starting Linden Cafe Bot..." -ForegroundColor Cyan
Write-Host ""

# Check if config exists
if (-not (Test-Path "src/config.json")) {
  Write-Host "❌ Config not found! Run setup-config.ps1 first:" -ForegroundColor Red
  Write-Host "   .\setup-config.ps1" -ForegroundColor Yellow
  exit 1
}

# Install dependencies
Write-Host "Installing dependencies..." -ForegroundColor Cyan
npm install

if ($LASTEXITCODE -ne 0) {
  Write-Host "❌ npm install failed" -ForegroundColor Red
  exit 1
}

Write-Host ""
Write-Host "Starting bot..." -ForegroundColor Green
npm start
