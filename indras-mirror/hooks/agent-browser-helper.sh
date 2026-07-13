#!/bin/bash
# agent-browser Hook - SessionStart
# Primes AI to use agent-browser CLI for web automation
# Version: 0.21.4

cat << 'HOOKEOF'

+===============================================================+
|     agent-browser CLI - Headless Browser Automation            |
+===============================================================+

agent-browser is a fast Rust CLI for AI browser automation.
Use it for web scraping, form filling, testing, and data extraction.

## Core Workflow

1. Open page:   `agent-browser open <url>`
2. Snapshot:    `agent-browser snapshot -i` (returns refs like @e1, @e2)
3. Interact:    Use refs from snapshot
4. Re-snapshot: After navigation or DOM changes

## SMART STRATEGIES — Pivot When Stuck

**CRITICAL: Don't retry failing approaches.** Escalation ladder:

  1. `snapshot -i` — Interactive elements (first attempt)
  2. `find text "..."` — Search by visible text
  3. `get text @eN` / `get html @eN` — Extract specific element content
  4. `eval "..."` — Arbitrary JS — MOST POWERFUL fallback
  5. `screenshot` + vision — Last resort (canvas/images only)

### Common Fixes

  - Page not loaded → `wait --load networkidle`
  - Stale refs → Re-snapshot after every action
  - Gmail search stuck → Use `open <full-search-url>` instead of typing
  - Can't find element → `eval "document.querySelector('...')?.textContent"`
  - Daemon running → `agent-browser close` first

### Token Efficiency

  - `snapshot -i` > `snapshot` (60%+ fewer tokens)
  - `get text @eN` for specific content (not full snapshot)
  - `eval` with targeted selectors for bulk data extraction
  - Screenshot only for verification, not primary info

## AUTHENTICATED SESSIONS

For websites requiring login, use your Chrome profile:

```bash
agent-browser open <url> --profile ~/.config/google-chrome/Default
```

This profile is pre-authenticated with:
- Google (Gmail, Drive, etc.)
- Facebook (Messenger)
- Other sites you log into in Chrome

## Key Commands

### Navigation
```bash
agent-browser open <url>       # Navigate (auto-https)
agent-browser back/forward      # History navigation
agent-browser reload            # Refresh page
agent-browser close             # Close browser
```

### Page Analysis
```bash
agent-browser snapshot          # Full accessibility tree
agent-browser snapshot -i       # Interactive elements only (BEST)
agent-browser snapshot -c       # Compact output
agent-browser screenshot [path] # Take screenshot
agent-browser screenshot --full # Full page
agent-browser screenshot --annotate # Labeled screenshot
```

### Interactions (use @refs from snapshot)
```bash
agent-browser click @e1         # Click
agent-browser fill @e2 "text"  # Clear and type
agent-browser type @e2 "text"  # Type without clearing
agent-browser press Enter       # Press key
agent-browser select @e1 "opt" # Dropdown
agent-browser scroll down 500  # Scroll page
```

### Finding Elements
```bash
agent-browser find text "Sign In" click
agent-browser find role button click --name Submit
agent-browser find label "Email" fill "test@test.com"
```

### Get Information
```bash
agent-browser get text @e1      # Element text
agent-browser get value @e1    # Input value
agent-browser get attr @e1 href # Attribute
agent-browser get title         # Page title
agent-browser get url           # Current URL
```

### JavaScript (Trump Card)
```bash
agent-browser eval "document.title"        # Run JS
agent-browser eval "JSON.stringify([...document.querySelectorAll('a')].map(a => ({text: a.textContent.trim(), href: a.href})))"
```

### Advanced
```bash
agent-browser cookies get/set/clear        # Cookie management
agent-browser tab new/list/close           # Tab management
agent-browser --session <name>            # Isolated session
agent-browser --headed                     # Show browser window
agent-browser --user-agent "..."           # Custom UA
agent-browser batch                        # Batch commands
```

## General Rules

  1. Re-snapshot after every action — refs go stale
  2. `eval` beats guessing — query DOM directly when stuck
  3. Don't retry the same failing search — change approach
  4. `get text @eN` for specific content — fewer tokens
  5. Verify pages with `get url` or `get title`
  6. `wait --load networkidle` after SPA navigation
  7. `agent-browser close` when done — frees daemon
  8. Extract actual text via eval, never guess amounts from screenshots

## File Paths
- Chrome Profile: ~/.config/google-chrome/Default
- Skill Reference: ~/.claude/skills/agent-browser/SKILL.md
- Full Help: ~/.claude/skills/agent-browser/HELP.md

HOOKEOF
