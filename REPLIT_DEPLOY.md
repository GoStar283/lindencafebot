# Deploy Linden Cafe Bot to Replit (Free 24/7 with UptimeRobot)

This guide sets up your bot on **Replit** (free hosting) + **UptimeRobot** (free ping service) for true 24/7 uptime without paying anything.

---

## **Step 1: Create a Replit Account**

1. Go to https://replit.com
2. Click **Sign up** (top right)
3. Choose **Sign up with GitHub** (easiest)
4. Authorize Replit
5. Done! You're in Replit

---

## **Step 2: Create a Replit Project from Your GitHub Repo**

1. In Replit dashboard, click **+ Create** (top left)
2. Click **Import from GitHub**
3. Paste your GitHub repo URL:
   ```
   https://github.com/YOUR_USERNAME/linden-cafe-bot
   ```
   (Replace `YOUR_USERNAME` with your actual GitHub username)
4. Click **Import from GitHub**
5. Replit will import all your files. Wait a few seconds for it to load.

---

## **Step 3: Set Up Environment Variables in Replit**

Your bot needs Discord secrets. Add them to Replit:

1. In Replit, look for the **Secrets** icon (padlock icon, left sidebar)
2. Click **Add Secret** for each of these:

| Key | Value |
|-----|-------|
| `DISCORD_BOT_TOKEN` | Your bot token |
| `CLIENT_ID` | Your application ID |
| `GUILD_ID` | Your server ID |
| `BOARD_CHANNEL_ID` | Your board channel ID |
| `ADMIN_ROLE_IDS` | Your admin role IDs (comma-separated) |

3. After adding all secrets, Replit will restart the bot automatically

---

## **Step 4: Run Your Bot in Replit**

1. Click the **Run** button (top center, green button)
2. Replit will run `npm install` and then `npm start`
3. You should see output in the console: `✓ Bot logged in as Linden Cafe Bot#1234`
4. The bot is now running! ✅

---

## **Step 5: Get Your Replit Public URL**

Your Replit project has a public URL that we'll use for pinging:

1. Look at the top of the Replit window
2. You should see a URL like: `https://linden-cafe-bot.USERNAME.repl.co`
3. **Copy this URL** — you'll need it for UptimeRobot

---

## **Step 6: Set Up UptimeRobot (Ping Service)**

UptimeRobot will ping your bot every 5 minutes to keep it from going to sleep.

1. Go to https://uptimerobot.com
2. Click **Sign Up** (top right)
3. Create an account with email or GitHub
4. After login, click **Add Monitor** (top left)
5. Fill in:
   - **Monitor Type:** HTTP(s)
   - **Friendly Name:** `Linden Cafe Bot`
   - **URL:** Paste your Replit URL from Step 5 (e.g., `https://linden-cafe-bot.USERNAME.repl.co`)
   - **Monitoring Interval:** 5 minutes
6. Click **Create Monitor**

Done! UptimeRobot will now ping your bot every 5 minutes, keeping it online 24/7.

---

## **Step 7: Test Your Bot**

1. Go to your Discord server
2. Check the **member list** — you should see **Linden Cafe Bot** with a **green online status** ✅
3. Try the `/ping` command in any channel
4. If the bot replies **"Pong!"** — it's working! 🎉

---

## **Verify Everything is Running**

- ✅ Replit project is running (green **Run** button)
- ✅ UptimeRobot is monitoring your Replit URL
- ✅ Bot is online in Discord
- ✅ `/ping` command works

**Your bot is now online 24/7 for FREE!**

---

## **Troubleshooting**

**Bot is offline:**
- In Replit, click **Run** again to restart
- Check Secrets — did you add all 5 variables?
- Check bot token is correct (from Discord Developer Portal)

**Replit console shows errors:**
- Click the **Secrets** icon and verify all variables are set
- Try clicking **Run** again to restart

**UptimeRobot shows "Down":**
- Make sure Replit project is running (green Run button)
- Check your Replit URL is correct in UptimeRobot
- Wait a few minutes — it takes time to register

---

## **Keep Bot Running Forever**

As long as:
1. ✅ Your Replit project keeps running (Replit keeps it running)
2. ✅ UptimeRobot pings it every 5 minutes (prevents sleep)
3. ✅ Your bot code is correct (it is!)

Your bot will be **online 24/7 completely FREE!**

