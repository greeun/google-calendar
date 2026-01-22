# Google Calendar Skill

[한국어](README.ko.md)

Manage Google Calendar events directly from Claude Code using simple natural language commands.

## Features

- **View Events**: Today's schedule, weekly agenda, specific dates
- **Create Events**: Add events with natural language time expressions
- **Search Events**: Find events by keyword across all calendars
- **Delete Events**: Remove events by title and date
- **Multiple Calendars**: Support for 25+ calendars simultaneously

## Quick Start

### 1. Install gcalcli

```bash
brew install gcalcli
```

### 2. Configure Google Cloud

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project (or select existing)
3. **Enable Google Calendar API**:
   - Navigate to "APIs & Services" → "Library"
   - Search "Google Calendar API" → Enable

### 3. Create OAuth Credentials

1. "APIs & Services" → "Credentials"
2. "Create Credentials" → "OAuth client ID"
3. Configure consent screen (External, app name, email)
4. Application type: **Desktop app**
5. Name: `gcalcli`
6. Copy **Client ID** and **Client Secret**

### 4. Authenticate

```bash
gcalcli list
```

Enter your Client ID and Client Secret when prompted. Browser will open for Google authentication.

**Done!** Credentials are saved to `~/.gcalcli_oauth`

## Usage

Just talk to Claude naturally. The skill handles everything automatically.

### View Events

```
"Show me today's schedule"
"What's on my calendar this week?"
"Events on January 28th"
"Next week's agenda"
```

### Create Events

```
"Schedule a team meeting tomorrow at 2pm"
"Add a seminar on January 28th at 8pm for 2 hours"
"Set up standup next Monday at 9am"
```

### Search Events

```
"Find all seminar events"
"Search for meetings this month"
```

### Delete Events

```
"Delete the test meeting on January 23rd"
"Remove tomorrow's 3pm appointment"
```

## File Structure

```
google-calendar/
├── SKILL.md            # Skill definition and commands
├── README.md           # This document
└── scripts/
    └── gcal.sh        # Wrapper script (auto-checks auth)
```

**User config (auto-created):**
```
~/.gcalcli_oauth       # OAuth token
```

## How It Works

```
User: "Add seminar tomorrow at 8pm"
  ↓
Claude → scripts/gcal.sh add --title "Seminar" --when "tomorrow 20:00"
  ↓
gcal.sh → checks auth → calls gcalcli
  ↓
Event created ✅
```

## Troubleshooting

### "gcalcli not found"

```bash
brew install gcalcli
```

### "OAuth authentication required"

The wrapper script shows setup instructions automatically. Follow Quick Start steps 2-4.

### Re-authenticate

```bash
rm ~/.gcalcli_oauth
gcalcli list
```

## Advanced Usage

### Multiple Calendars

List all calendars:
```bash
./scripts/gcal.sh list
```

The skill queries all calendars simultaneously. Events show which calendar they belong to.

### Time Formats

**Natural language (recommended):**
- `tomorrow 2pm`
- `next monday 10am`
- `friday afternoon`

**Absolute:**
- `2026-01-28 20:00`

### Event Duration

Default: 60 minutes

Specify duration in your request:
```
"Add a 2-hour meeting tomorrow at 3pm"
"Schedule 30-minute standup next Monday"
```

## Technical Details

**gcalcli version tested:** 4.5.1
**Calendars supported:** 25+ simultaneously
**Authentication:** OAuth 2.0 (Desktop app)

## Links

- [gcalcli](https://github.com/insanum/gcalcli)
- [Google Calendar API](https://developers.google.com/calendar)
- [Google Cloud Console](https://console.cloud.google.com/)

## License

MIT
