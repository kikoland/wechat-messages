# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project wechat-messages

**Send Messages on the WeChat App (macOS)**

### Core Goal
Send a specified message at a precise time to the WeChat desktop app running on macOS.

### CLI Interface
```
send-wechat -c <contact> -t now|<datetime> -m "message text"
```
- `-c` target contact or group name (searched via WeChat's Cmd+F); omit to send to current conversation
- `-t now` sends immediately; `-t <datetime>` schedules for a specific time
- `-m` specifies the message content

### Architecture
- **`send-wechat`** — Bash CLI entry point. Parses args, handles scheduling (sleep-based delay), invokes the AppleScript.
- **`lib/send-message.applescript`** — AppleScript that drives WeChat via System Events. If a contact is specified, uses Cmd+F to search and open the conversation, then types and sends the message. Handles multi-line messages with Shift+Enter.

### How It Works
- Zero external dependencies — uses only macOS built-in `osascript` and System Events
- WeChat has no scripting API; automation is done via UI keystroke injection
- Sends to the **currently open conversation** in WeChat
- Scheduling uses `sleep` with epoch delta computed via BSD `date -j`

### Prerequisites
- macOS only
- WeChat desktop app must be running and logged in with a conversation open
- Terminal app must have **Accessibility permissions** (System Settings > Privacy & Security > Accessibility)

### Testing
```bash
# Send to a specific contact
./send-wechat -c "File Transfer" -t now -m "test message"

# Send to current conversation
./send-wechat -t now -m "test message"

# Scheduled send (30 seconds from now)
./send-wechat -c "John" -t "$(date -v+30S '+%H:%M:%S')" -m "scheduled test"
```

### Installation
```bash
ln -s "$(pwd)/send-wechat" /usr/local/bin/send-wechat
```
