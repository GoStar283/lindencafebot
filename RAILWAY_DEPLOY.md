# Deploy Linden Cafe Bot to Railway (24/7 Hosting)

Railway keeps your bot online 24/7 for free (with limitations). Follow these steps:

## Step 1: Prepare Your GitHub Repo

Railway deploys from GitHub. You need to push this project to GitHub first.

### Option A: Create a new GitHub repo (if you don't have one)

1. Go to https://github.com/new
2. Create a new repository named `linden-cafe-bot` (or any name you want)
3. Do NOT initialize with README (you already have one)
4. Click **Create repository**
5. Follow GitHub's instructions to push your local code:

```powershell
cd "C:\Users\Jonas Schule\JuTech Website\LindenCafeBot"
git init
git add .
git commit -m "Initial commit: Linden Cafe Bot"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/linden-cafe-bot.git
git push -u origin main
```

Replace `YOUR_USERNAME` with your GitHub username.

### Option B: Push to an existing repo
If you already have a GitHub repo, just push:
```powershell
cd "C:\Users\Jonas Schule\JuTech Website\LindenCafeBot"
git add .
git commit -m "Linden Cafe Bot setup"
git push
```

---

## Step 2: Create a Railway Account and Deploy

1. Go to https://railway.app
2. Click **Login** (top right) → **Sign up with GitHub**
3. Authorize Railway to access your GitHub account
4. After login, click **Create New Project** → **Deploy from GitHub repo**
5. Select your `linden-cafe-bot` repository from the list
6. Click **Deploy Now**

Railway will start building and deploying. This takes 1-2 minutes. You'll see a green checkmark when it's done.

---

## Step 3: Add Environment Variables

Your bot needs the Discord token and IDs to run. Add them to Railway:

1. In Railway dashboard, click your **Linden Cafe Bot** project
2. Click the **Variables** tab (or Settings → Variables)
3. Click **Add Variable** and paste each one:

| Key | Value |
|-----|-------|
| `DISCORD_BOT_TOKEN` | Your bot token from Discord Developer Portal |
| `CLIENT_ID` | Your application ID from Discord Developer Portal |
| `GUILD_ID` | Your server ID (right-click server in Discord → Copy Server ID) |
| `BOARD_CHANNEL_ID` | Your board channel ID (right-click channel → Copy Channel ID) |
| `ADMIN_ROLE_IDS` | Comma-separated role IDs (e.g., `123456789,987654321`) |

4. Click **Save** after adding each variable
5. Railway will automatically restart the bot with the new variables

---

## Step 4: Verify Bot is Online

1. Go to your Discord server
2. Check the member list — you should see **Linden Cafe Bot** with a green/online status
3. Try the `/ping` command — if the bot replies "Pong!", it's working!

---

## Step 5: Monitor Logs (Optional)

To see bot logs in Railway:
1. Open your Railway project
2. Click **Deployments** → select the latest deployment
3. Scroll down to see console output / logs
4. If there are errors, they'll show here

---

## Troubleshooting

**Bot is offline:**
- Check Variables tab — did you add all 5 required variables?
- Check bot token is correct (from Discord Developer Portal)
- Check guild/channel/role IDs are valid (use "Copy ID" in Discord with Developer Mode ON)

**Bot not responding to commands:**
- Make sure bot is invited to your server with Slash Commands permission
- Invite link: `https://discord.com/api/oauth2/authorize?client_id=YOUR_CLIENT_ID&permissions=8&scope=bot%20applications.commands`
- Replace `YOUR_CLIENT_ID` with your actual client ID

**Railway deploys but then crashes:**
- Click **Deployments** in Railway and scroll to logs
- Common issue: token is invalid or guild/channel IDs don't exist

---

## Keep Bot Running 24/7

Railway free tier allows limited runtime. To keep your bot running continuously:
- Upgrade to Railway's **Pro plan** ($5/month) for unlimited runtime
- Or use Railway's free tier which gives ~500 hours/month (enough for 24/7 with some downtime)

For truly unlimited 24/7, consider:
- **Render** (similar to Railway, free tier: https://render.com)
- **Fly.io** (free tier available: https://fly.io)
- **Self-hosted VPS** (Linode, DigitalOcean, etc. — $5-10/month)

