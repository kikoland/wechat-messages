# send-wechat

Send messages to WeChat contacts from the command line on macOS.

## How it works

Uses AppleScript + System Events to automate the WeChat desktop app UI — searches for a contact, types the message, and sends it. Supports scheduling messages for a specific time.

## Usage

```bash
send-wechat -c <contact> -t <time> -m <message>
```

| Flag | Description |
|------|-------------|
| `-c` | Contact or group name (omit to send to current conversation) |
| `-t` | `now` or a datetime (`14:30`, `2026-03-24 18:00:00`) |
| `-m` | Message text |

### Examples

```bash
send-wechat -c "John" -t now -m "Hey!"
send-wechat -c "Family Group" -t "14:30" -m "See you at dinner"
send-wechat -t now -m "Reply to current chat"
```

## Setup

1. Install: `ln -s "$(pwd)/send-wechat" /usr/local/bin/send-wechat`
2. Grant Accessibility permissions to your terminal app:
   **System Settings > Privacy & Security > Accessibility**
3. WeChat must be running and logged in.

## Limitations

- macOS only
- Screen must be unlocked (UI automation requires an active GUI session)
- Contact search selects the first match — use a specific enough name
