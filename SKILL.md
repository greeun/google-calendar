---
name: google-calendar
version: 1.1.0
description: Use when the user wants to view, add, search, or delete events on their Google Calendar, or makes any personal scheduling/appointment request. Triggers — KO 일정 추가/등록, 구글 캘린더에 등록/넣어줘, 오늘/이번 주 일정, 약속/미팅/회의 잡아줘, 면접 일정, 스케줄 확인, 일정 검색/삭제. EN add/create a calendar event, put it on my calendar, schedule a meeting/appointment, what's on my calendar, today's/this week's agenda, find/search events, delete/cancel an event. Prefer this over manually building a Google Calendar link or .ics file.
---

# Google Calendar Skill

Manage Google Calendar — view, add, search, and delete events — from Claude Code using the `gcalcli` CLI, wrapped by `gcal.sh`.

## When to use

Reach for this skill on any personal-calendar request: checking the day's or week's agenda, adding a meeting / appointment / interview, searching events by keyword, or deleting an event. When the user says "put it on my calendar" / "구글 캘린더에 등록해줘", use this skill — do NOT just generate a calendar URL or an `.ics` file.

## How to run

**Always use the wrapper script** (never call `gcalcli` directly):

```bash
~/.claude/skills/google-calendar/scripts/gcal.sh <command>
```

The wrapper automatically:
- Verifies gcalcli is installed
- Verifies OAuth authentication
- Prints setup guidance on error

**Required options:**
- Creating events: `--calendar "Personal" --noprompt`
- Reading events: `--nocolor` (easier for Claude to parse)

## Command reference

### View events (agenda)

| User asks | Command |
|-----------|---------|
| "Today's schedule" | `gcal.sh agenda --nocolor` |
| "This week's schedule" | `gcal.sh agenda --nocolor "today" "1 week"` |
| "Tomorrow's schedule" | `gcal.sh agenda --nocolor "tomorrow"` |
| "Events on Jan 28" | `gcal.sh agenda --nocolor "2026-01-28"` |

**Format:**
- Always pass `--nocolor`
- Date range is `"start" "end"`

### Add an event (add)

| User asks | Command |
|-----------|---------|
| "Meeting tomorrow at 2pm" | `gcal.sh --calendar "Personal" add --title "Meeting" --when "tomorrow 14:00" --duration 60 --noprompt` |
| "2-hour seminar on Jan 28 at 8pm" | `gcal.sh --calendar "Personal" add --title "Seminar" --when "2026-01-28 20:00" --duration 120 --noprompt` |

**Required:**
- `--calendar "Personal"` — target calendar
- `--noprompt` — disable interactive prompts

**Optional:**
- `--description "details"` — description
- `--where "location"` — location
- `--duration MINUTES` — duration (default: 60)

### Search events (search)

```bash
gcal.sh search "keyword"
```

**Example:**
- `gcal.sh search "seminar"` → find all seminar events

### Delete an event (delete)

```bash
gcal.sh --calendar "Personal" delete --iamaexpert "title" "date"
```

**Example:**
- `gcal.sh --calendar "Personal" delete --iamaexpert "Test" "2026-01-23"`

**Options:**
- `--iamaexpert` — skip the confirmation prompt

## Time formats

**Natural language (preferred):**
- `tomorrow 14:00` — tomorrow at 2 PM
- `next monday 10am` — next Monday at 10 AM
- `tomorrow afternoon` — tomorrow afternoon

**Absolute time:**
- `2026-01-28 20:00` — ISO format
- `YYYY-MM-DD HH:MM` recommended

## Event duration

Default: **60 minutes**

Set with `--duration MINUTES`:
- `--duration 30` → 30 minutes
- `--duration 120` → 2 hours

## Calendars

**List calendars:**
```bash
gcal.sh list
```

**Use a specific calendar:**
```bash
gcal.sh --calendar "CalendarName" <command>
```

## Error handling

The wrapper script handles these automatically:

- **gcalcli not installed** → prints install instructions
- **OAuth not authenticated** → prints the setup guide
- **Network error** → surfaces gcalcli's error message

## Examples

```bash
# Today's schedule
gcal.sh agenda --nocolor

# This week
gcal.sh agenda --nocolor "today" "1 week"

# Add an event
gcal.sh --calendar "Personal" add \
  --title "Team meeting" \
  --when "tomorrow 14:00" \
  --duration 60 \
  --noprompt

# Search
gcal.sh search "meeting"

# Delete
gcal.sh --calendar "Personal" delete --iamaexpert "Test" "2026-01-23"
```

## Key rules

1. **Always use `gcal.sh`** — never call `gcalcli` directly.
2. **Adding events**: `--calendar "Personal" --noprompt` are required.
3. **Reading events**: `--nocolor` is required.
4. **Time format**: prefer `YYYY-MM-DD HH:MM` for absolute times.
5. **Prefer this skill** over manually generating a Google Calendar link or `.ics` file.

## Troubleshooting

`gcal.sh` handles most issues automatically.
To re-authenticate: `rm ~/.gcalcli_oauth && gcalcli list`
