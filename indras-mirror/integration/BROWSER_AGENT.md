# agent-browser - Browser Automation CLI

## Overview

`agent-browser` is a headless browser automation CLI (v0.21.4) built for AI agents. It controls Chromium via CDP (Chrome DevTools Protocol) and provides an accessibility tree with element refs (@e1, @e2, etc.) for easy interaction.

**Status:** PRODUCTION READY - Fully functional

## Installation

```bash
# Install
npm install -g agent-browser
agent-browser install  # Download Chromium

# Or use wrapper (recommended)
browser-agent <command>
```

## IMPORTANT - Authentication

**ALWAYS use Chrome profile for login-required sites:**

```bash
browser-agent open <url> --profile ~/.config/google-chrome/Default
```

### Your Chrome Profile

**Location:** `~/.config/google-chrome/Default`

**Contains authenticated sessions for:**
- Google (Gmail, Drive, Gemini, YouTube)
- Facebook (Messenger)
- Reddit (ExcidoMusic)
- ChatGPT (Malich Coory)
- All Chrome bookmarks + 1358 imported Firefox bookmarks

## Core Workflow

```
1. browser-agent open <url> --profile ~/.config/google-chrome/Default
2. browser-agent snapshot -i          # Get interactive elements
3. Use refs: browser-agent click @e5
4. browser-agent snapshot -i          # Re-snapshot after changes
```

## Commands Reference

### Navigation

```bash
browser-agent open <url>                              # Open URL
browser-agent open <url> --profile ~/.config/google-chrome/Default   # With auth
browser-agent back                                    # Go back
browser-agent forward                                 # Go forward
browser-agent reload                                  # Refresh
browser-agent close                                  # Close browser
```

### Page Analysis

```bash
browser-agent snapshot                     # Full accessibility tree
browser-agent snapshot -i                   # Interactive elements ONLY (BEST)
browser-agent snapshot -c                   # Compact output
browser-agent snapshot -d <n>              # Limit depth
browser-agent snapshot -s "<selector>"   # Scope to CSS selector
```

### Element Interaction (use @refs)

```bash
browser-agent click @e1                    # Click
browser-agent dblclick @e1                   # Double-click
browser-agent fill @e2 "<text>"            # Clear and type
browser-agent type @e2 "<text>"            # Type without clearing
browser-agent press Enter                    # Press key
browser-agent select @e1 "<option>"        # Dropdown
browser-agent scroll down 500                # Scroll (default 300px)
browser-agent scroll up 200
browser-agent scrollintoview @e1            # Scroll element into view
browser-agent hover @e1                    # Hover
browser-agent check @e1                     # Check checkbox
browser-agent uncheck @e1                   # Uncheck
```

### Finding Elements

```bash
browser-agent find text "Sign In" click
browser-agent find text "Sign In" click --exact   # Exact match
browser-agent find role button --name Submit
browser-agent find label "Email" fill "test@test.com"
browser-agent find placeholder "Search" type "query"
browser-agent find nth 2 "a" click               # Nth element
```

### Get Information

```bash
browser-agent get text @e1                  # Element text
browser-agent get value @e1                # Input value
browser-agent get attr @e1 href            # Attribute value
browser-agent get html @e1                # InnerHTML
browser-agent get title                     # Page title
browser-agent get url                       # Current URL
browser-agent get count ".item"            # Count elements
browser-agent get box @e1                  # Bounding box
browser-agent get styles @e1               # Computed styles
```

### State Checks

```bash
browser-agent is visible @e1
browser-agent is enabled @e1
browser-agent is checked @e1
```

### JavaScript Execution

```bash
browser-agent eval "document.title"
browser-agent eval "navigator.userAgent"
browser-agent eval "document.querySelector('img').src"
```

### Wait Conditions

```bash
browser-agent wait @e1                    # Wait for element
browser-agent wait 2000                   # Wait milliseconds
browser-agent wait --text "Success"      # Wait for text
browser-agent wait --url "**/dashboard" # Wait for URL
browser-agent wait --load networkidle     # Wait for network idle
```

### Screenshot

```bash
browser-agent screenshot                          # Save to temp
browser-agent screenshot path.png                  # Specific path
browser-agent screenshot --full                    # Full page
browser-agent screenshot --annotate                # Labeled for AI
browser-agent pdf output.pdf                       # Save as PDF
```

### Cookies & Storage

```bash
browser-agent cookies              # Get all cookies
browser-agent cookies set n v      # Set cookie
browser-agent cookies clear        # Clear all
browser-agent storage local         # Get localStorage
browser-agent storage local set k v # Set value
```

### Network

```bash
browser-agent network requests              # View requests
browser-agent network requests --filter api # Filter
browser-agent network route <url> --abort  # Block URL
browser-agent network route <url> --body '{}'  # Mock
```

### Tabs

```bash
browser-agent tab              # List tabs
browser-agent tab new [url]   # New tab
browser-agent tab 2           # Switch to tab 2
browser-agent tab close        # Close current
browser-agent tab close 2      # Close tab 2
```

### Browser Settings

```bash
browser-agent set viewport 1920 1080         # Viewport
browser-agent set device "iPhone 14"         # Emulate device
browser-agent set geo 37.7749 -122.4194     # Geolocation
browser-agent set headers '{"X-Key":"v"}'   # Headers
browser-agent set credentials user pass      # Basic auth
browser-agent set media dark                 # Dark mode
browser-agent set offline on                # Offline mode
```

### Sessions

```bash
browser-agent --session test1 open site.com  # Isolated session
browser-agent --session-name myapp           # Auto-save state
browser-agent connect 9222                   # Connect to browser
```

### Bot Detection Avoidance

```bash
browser-agent open <url> \
  --user-agent "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36" \
  --args "--disable-blink-features=AutomationControlled"
```

## Examples

### Open Gmail and Read Emails

```bash
browser-agent open https://mail.google.com --profile ~/.config/google-chrome/Default
browser-agent snapshot -i
# Output shows refs like @e82, @e85 for emails
browser-agent click @e82  # Click first email
browser-agent wait 2000
browser-agent snapshot -i  # See email content
```

### Search Reddit

```bash
browser-agent open https://old.reddit.com --profile ~/.config/google-chrome/Default
browser-agent find text "Search" fill "AI news"
browser-agent press Enter
browser-agent wait --load networkidle
browser-agent snapshot -i
```

### Upload File to Gemini

```bash
browser-agent open https://gemini.google.com --profile ~/.config/google-chrome/Default
browser-agent snapshot -i
browser-agent click @e9  # Click upload button
# Use xdotool for file picker
xdotool type --delay 50 ~/Downloads/photo.png
xdotool key Return
```

### Fill and Submit Form

```bash
browser-agent open https://example.com/form --profile ~/.config/google-chrome/Default
browser-agent snapshot -i
browser-agent fill @e1 "username"
browser-agent fill @e2 "password"
browser-agent click @e3  # Submit button
browser-agent wait 2000
```

## Headed Browser (Visible)

For debugging or manual tasks:

```bash
# Use chrome-headed (recommended)
chrome-headed https://facebook.com

# Or agent-browser directly
browser-agent close
agent-browser --headed open <url> --profile ~/.config/google-chrome/Default
```

## Troubleshooting

### "Daemon already running"
```bash
browser-agent close && browser-agent open <url>
```

### Element not found
- Re-run `browser-agent snapshot -i` - refs change after navigation
- Elements may have new refs after DOM changes

### Upload file not working
```bash
# Click upload button first
browser-agent click @e9  # Upload button

# Then use xdotool for file picker
xdotool type --delay 50 /path/to/file.png
xdotool key Return
```

### Google blocks login
- **Use Chrome profile** instead of trying to log in programmatically
- The profile already has your session cookies

## Comparison: MCP vs CLI

Per benchmarks, CLI tools use **37% fewer tokens** than MCP:

| Aspect | MCP | CLI (agent-browser) |
|--------|-----|---------------------|
| Tool definitions | Full JSON schema each call | Single generic tool |
| Token cost | High | ~37% lower |
| Flexibility | Fixed schema | Dynamic via refs |
| **Recommendation** | Avoid for browser | **Use CLI** |

## File Paths

```
~/.config/google-chrome/Default                      # Chrome profile
~/.config/google-chrome/Default/Bookmarks            # Bookmarks
~/.claude/skills/agent-browser/SKILL.md             # Full docs
~/.claude/skills/agent-browser/HELP.md              # Help docs
~/.claude/hooks/agent-browser-helper.sh              # Hook script
~/.local/bin/browser-agent                           # Help wrapper
~/.local/bin/chrome-headed                           # Headed launcher
/tmp/agent-browser/                                  # Screenshots
```

## Installed Commands

| Command | Purpose |
|---------|---------|
| `browser-agent` | Help wrapper (use this) |
| `agent-browser` | Actual CLI (wrapped by browser-agent) |
| `chrome-headed` | Launch visible browser |

---

Last Updated: 2026-03-22
