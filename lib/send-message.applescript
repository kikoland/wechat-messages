-- send-message.applescript
-- Sends a message to a WeChat contact via UI automation.
-- Usage: osascript send-message.applescript <contact> <message>
-- If contact is "__CURRENT__", sends to the currently open conversation.
-- Requires: Accessibility permissions for the calling terminal app.

on run argv
    if (count of argv) < 2 then
        error "Usage: osascript send-message.applescript <contact> <message>"
    end if

    set contactName to item 1 of argv
    set messageText to item 2 of argv

    -- Check that WeChat is running
    tell application "System Events"
        if not (exists process "WeChat") then
            error "WeChat is not running. Please launch WeChat and open a conversation first."
        end if
    end tell

    -- Activate WeChat and bring it to the front
    tell application "WeChat" to activate
    delay 0.5

    tell application "System Events"
        tell process "WeChat"
            set frontmost to true
            delay 0.3

            -- Navigate to the target contact if specified
            if contactName is not "__CURRENT__" then
                -- Cmd+F opens the search bar in WeChat
                keystroke "f" using {command down}
                delay 0.5

                -- Type the contact name to search
                keystroke contactName
                delay 1.0

                -- Press Enter to select the first search result
                key code 36
                delay 0.5
            end if

            -- Split on newlines: WeChat uses Shift+Enter for line breaks within a message
            set AppleScript's text item delimiters to linefeed
            set messageParts to text items of messageText
            set AppleScript's text item delimiters to ""

            repeat with i from 1 to count of messageParts
                keystroke (item i of messageParts)
                if i < (count of messageParts) then
                    -- Shift+Enter for newline within message
                    key code 36 using {shift down}
                    delay 0.1
                end if
            end repeat

            -- Press Enter to send
            delay 0.2
            key code 36
        end tell
    end tell
end run
