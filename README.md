# Linden Cafe Discord Bot

A Discord bot for managing gaming sessions with member tracking, goal setting, and Trello integration.

## Features

- **Session Management**: Create sessions with multiple role types (Co-Host, Trainer, Helper)
- **Session Types**: Staff Training, Shift, Promotional Shift
- **Member Tracking**: Track guild member count and progress toward goals
- **Team Joins**: Button-based team role assignment with spot limits
- **Admin Controls**: Delete sessions, manage goals, configure settings
- **Status Lifecycle**: Planned → Starting Soon → On-Going → Concluded/Cancelled
- **Trello Integration**: Auto-post sessions to Trello boards (coming soon)

## Quick Start

### 1. Setup

Run the interactive configuration script:

```powershell
.\setup-config.ps1
```

You'll need:
- **Bot Token**: [Discord Developer Portal](https://discord.com/developers/applications) → Your App → Bot → Copy Token
- **Application ID**: General Information tab
- **Guild ID**: Right-click your server → Copy Server ID (enable Developer Mode)
- **Board Channel ID**: Right-click the channel → Copy Channel ID
- **Admin Role IDs** (optional): Right-click role(s) → Copy Role ID

### 2. Run

```powershell
.\run-bot.ps1
```

This installs dependencies and starts the bot. You should see:
```
✓ Bot logged in as YourBot#0000
✓ Data files initialized
✓ Slash commands registered
```

### 3. Test

In Discord, use:
- `/ping` → Bot responds "Pong!"
- `/create-session [title] [time] [type]` → Creates and posts session to board channel
- Click buttons on the posted session to join roles

## Configuration

Edit `src/config.json` after setup:

```json
{
  "token": "YOUR_BOT_TOKEN",
  "clientId": "YOUR_CLIENT_ID",
  "guildId": "YOUR_GUILD_ID",
  "boardChannelId": "CHANNEL_ID_FOR_SESSIONS",
  "adminRoleIds": ["ROLE_ID_1", "ROLE_ID_2"],
  "sessionChannelId": "",
  "memberCountChannelId": ""
}
```

## Environment Variables (for hosting)

Set these instead of `src/config.json`:

```
DISCORD_BOT_TOKEN=your_token
CLIENT_ID=your_client_id
GUILD_ID=your_guild_id
BOARD_CHANNEL_ID=channel_id
ADMIN_ROLE_IDS=role_id_1,role_id_2
```

## Project Structure

```
LindenCafeBot/
├── src/
│   ├── bot.js              # Main bot code
│   ├── config.json         # Your credentials (created by setup)
│   └── config.example.json # Template
├── data/
│   ├── sessions.json       # Active sessions
│   └── admins.json         # Admin user IDs
├── setup-config.ps1        # Interactive config creator
├── run-bot.ps1             # Starts the bot
└── README.md               # This file
```

## Commands

- `/ping` - Test bot responsiveness
- `/create-session [title] [time] [type]` - Create a new session
  - `title`: Session name
  - `time`: Start time (e.g., "2:00 PM UTC")
  - `type`: Staff Training, Shift, or Promotional Shift

## Buttons

On posted sessions:
- **Join as Co-Host** - 1 spot max
- **Join as Trainer** - 2 spots max
- **Join as Helper** - 3 spots max
- **Delete** (admin only) - Remove session

## Troubleshooting

### Bot doesn't respond to commands
1. Check bot is online in Discord
2. Verify Application ID and Guild ID in config
3. Ensure bot has "Use Slash Commands" permission

### Commands not showing
1. Check bot is in your server
2. Verify slash commands are registered (look for "✓ Slash commands registered" in console)
3. Try closing and reopening Discord

### "Config not found" error
Run `.\setup-config.ps1` first to create `src/config.json`

## 24/7 Hosting

See [DEPLOYMENT.md](./DEPLOYMENT.md) for Railway, Render, Fly.io, Docker, and VPS options.

## Support

Check the console output for error messages or contact your server admins.
