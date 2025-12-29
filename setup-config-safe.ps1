# Interactive config setup for Linden Cafe Bot
# This script creates src/config.json with your Discord bot credentials

$configPath = "src/config.json"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Linden Cafe Bot - Setup Configuration" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if config already exists
if (Test-Path $configPath) {
  Write-Host "Config file already exists at $configPath" -ForegroundColor Yellow
  $overwrite = Read-Host -Prompt "Overwrite? (yes/no)"
  if ($overwrite -ne "yes") {
    Write-Host "Cancelled." -ForegroundColor Green
    exit 0
  }
}

Write-Host ""
Write-Host "You will need the following from Discord Developer Portal and your server:" -ForegroundColor Green
Write-Host "  1. Bot Token (Applications > Your Bot > Bot > Copy Token)"
Write-Host "  2. Application (Client) ID (Applications > General Information)"
Write-Host "  3. Guild (Server) ID (Right-click server icon, Copy Server ID)"
Write-Host "  4. Board Channel ID (Right-click channel, Copy Channel ID)"
Write-Host "  5. Admin Role IDs (comma-separated, Right-click roles, Copy Role ID)"
Write-Host ""

# Prompt the user for each value (no hard-coded defaults)
$token = Read-Host -Prompt "Bot Token (paste your bot token)"
$clientId = Read-Host -Prompt "Application (Client) ID"
$guildId = Read-Host -Prompt "Guild (Server) ID"
$boardChannelId = Read-Host -Prompt "Board Channel ID"
$adminRoleIds = Read-Host -Prompt "Admin Role IDs (comma-separated)"

# Parse admin role IDs
$adminArray = @()
if ($adminRoleIds -ne "") {
  $adminArray = @($adminRoleIds -split ',' | ForEach-Object { $_.Trim() })
}

# Create config object
$config = @{
  token = $token
  clientId = $clientId
  guildId = $guildId
  boardChannelId = $boardChannelId
  adminRoleIds = $adminArray
  sessionChannelId = ""
  memberCountChannelId = ""
} | ConvertTo-Json -Depth 10

# Ensure folder exists
if (-not (Test-Path (Split-Path $configPath))) {
  New-Item -ItemType Directory -Path (Split-Path $configPath) -Force | Out-Null
}

# Write to file
$config | Out-File -FilePath $configPath -Encoding UTF8
Write-Host ""
Write-Host "Success! Config saved to $configPath" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "  1. Run: .\run-bot.ps1" -ForegroundColor White
Write-Host "  2. Check bot is online in your Discord server" -ForegroundColor White
Write-Host "  3. Use /create-session to test the bot" -ForegroundColor White
Write-Host ""
