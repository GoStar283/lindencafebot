# Deployment Guide - Linden Cafe Bot

Run your bot 24/7 using one of these hosting platforms.

## Option 1: Railway (Recommended - Free Tier Available)

### Steps:

1. **Create Railway Account**
   - Go to [railway.app](https://railway.app)
   - Sign up with GitHub

2. **Deploy**
   - Click "New Project" → "Deploy from GitHub"
   - Connect your repository
   - Select the LindenCafeBot folder
   - Railway auto-detects `package.json` and `Procfile`

3. **Set Environment Variables**
   - In Railway dashboard, go to Variables
   - Add:
     ```
     DISCORD_BOT_TOKEN=your_token
     CLIENT_ID=your_client_id
     GUILD_ID=your_guild_id
     BOARD_CHANNEL_ID=board_channel_id
     ADMIN_ROLE_IDS=role_id_1,role_id_2
     ```

4. **Deploy**
   - Push to your repo or trigger deploy in Railway
   - Bot starts automatically

---

## Option 2: Render

### Steps:

1. **Create Render Account**
   - Go to [render.com](https://render.com)
   - Sign up

2. **Create New Web Service**
   - Click "New +" → "Web Service"
   - Connect GitHub repo
   - Select repository and branch

3. **Configure Service**
   - **Name**: linden-cafe-bot
   - **Environment**: Node
   - **Build Command**: `npm install`
   - **Start Command**: `node src/bot.js`
   - **Region**: Choose closest to you

4. **Set Environment Variables**
   - In the Environment section, add:
     ```
     DISCORD_BOT_TOKEN=your_token
     CLIENT_ID=your_client_id
     GUILD_ID=your_guild_id
     BOARD_CHANNEL_ID=board_channel_id
     ADMIN_ROLE_IDS=role_id_1,role_id_2
     ```

5. **Deploy**
   - Click "Create Web Service"
   - Render deploys automatically

---

## Option 3: Fly.io

### Steps:

1. **Install Flyctl**
   ```powershell
   # Using choco (if installed)
   choco install flyctl
   # Or download from https://fly.io/docs/hands-on/install-flyctl/
   ```

2. **Login**
   ```powershell
   flyctl auth login
   ```

3. **Initialize App**
   ```powershell
   cd LindenCafeBot
   flyctl launch
   ```
   - Choose app name (e.g., "linden-cafe-bot")
   - Choose region
   - Decline Postgres DB

4. **Set Secrets**
   ```powershell
   flyctl secrets set DISCORD_BOT_TOKEN=your_token
   flyctl secrets set CLIENT_ID=your_client_id
   flyctl secrets set GUILD_ID=your_guild_id
   flyctl secrets set BOARD_CHANNEL_ID=board_channel_id
   flyctl secrets set ADMIN_ROLE_IDS=role_id_1,role_id_2
   ```

5. **Deploy**
   ```powershell
   flyctl deploy
   ```

---

## Option 4: Docker (VPS/Self-Hosted)

### Steps:

1. **Build Image**
   ```powershell
   docker build -t linden-cafe-bot .
   ```

2. **Run Container**
   ```powershell
   docker run -d `
     -e DISCORD_BOT_TOKEN=your_token `
     -e CLIENT_ID=your_client_id `
     -e GUILD_ID=your_guild_id `
     -e BOARD_CHANNEL_ID=board_channel_id `
     -e ADMIN_ROLE_IDS=role_id_1,role_id_2 `
     --name linden-cafe-bot `
     linden-cafe-bot
   ```

3. **View Logs**
   ```powershell
   docker logs -f linden-cafe-bot
   ```

---

## Option 5: VPS (Ubuntu/Linux) with PM2

### Steps:

1. **SSH into VPS**
   ```bash
   ssh user@your-vps-ip
   ```

2. **Clone Repository**
   ```bash
   git clone your-repo-url
   cd LindenCafeBot
   ```

3. **Install Node.js**
   ```bash
   curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
   sudo apt install -y nodejs
   ```

4. **Create `.env` File**
   ```bash
   cat > .env << EOF
   DISCORD_BOT_TOKEN=your_token
   CLIENT_ID=your_client_id
   GUILD_ID=your_guild_id
   BOARD_CHANNEL_ID=board_channel_id
   ADMIN_ROLE_IDS=role_id_1,role_id_2
   EOF
   ```

5. **Install PM2**
   ```bash
   sudo npm install -g pm2
   ```

6. **Start Bot with PM2**
   ```bash
   pm2 start src/bot.js --name "linden-cafe-bot"
   pm2 startup
   pm2 save
   ```

7. **View Logs**
   ```bash
   pm2 logs linden-cafe-bot
   ```

---

## Choosing a Platform

| Platform | Cost | Ease | Downtime | Best For |
|----------|------|------|----------|----------|
| **Railway** | Free tier, then $5+/mo | ⭐⭐⭐⭐⭐ | Minimal | Small bots, learning |
| **Render** | Free tier limited | ⭐⭐⭐⭐⭐ | Occasional spins down | Hobby projects |
| **Fly.io** | Generous free tier | ⭐⭐⭐⭐ | Minimal | Worldwide distribution |
| **Docker (VPS)** | $5-20/mo server | ⭐⭐⭐ | Zero | Production use |
| **PM2 (VPS)** | $5-20/mo server | ⭐⭐ | Zero | Production use |

---

## Monitoring & Updates

### Check Bot Status (Railway)
- Dashboard shows green = online
- View logs in Deployments tab

### Update Bot Code
- Push to GitHub
- Railway auto-redeploys
- Or manually trigger redeploy

### View Live Logs
- Railway: Deployments → Logs
- Render: Logs tab
- Fly.io: `flyctl logs`
- Docker: `docker logs -f container_name`
- PM2: `pm2 logs`

---

## Troubleshooting

**Bot offline but says "deployed"**
- Check environment variables are set correctly
- Check bot token is valid
- View logs for error messages

**Commands not working**
- Verify `GUILD_ID` matches your server
- Check slash commands registered (logs show "✓ Slash commands registered")
- Restart bot: redeploy or restart container

**High CPU/Memory usage**
- Check for infinite loops in bot code
- Clear old sessions from `data/sessions.json` if hosted
- Restart bot

---

## Keeping Bot Running

All options above support 24/7 uptime automatically:
- **Railway/Render/Fly**: Restart on crash
- **Docker**: Use `--restart=always` flag
- **PM2**: Auto-restart with `pm2 startup` + `pm2 save`
