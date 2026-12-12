# Demo script — matcha-agent (60–90 seconds)

Record at 1080p, Matcha window maximized, agent panel visible. No audio narration needed; on-screen captions suffice.

## Shots

1. **0:00–0:08 — The promise**
   Matcha Search new tab, privacy shield showing blocked trackers count. Caption: “A browser your AI agent drives — visibly.”

2. **0:08–0:25 — Ask and watch**
   Terminal/agent prompt: “Open example.com in Matcha and summarize the page.”
   Agent runs `ping` → `tabs create` → `goto` → `snapshot` → `text`. Matcha opens a new agent tab; the action strip above the page narrates each step; the snapshot ref highlights the clicked search box.

3. **0:25–0:45 — Act with highlights**
   Agent fills the search box (`fill --ref m5`), presses Enter, waits, screenshots. Each target element flashes/highlights before the click. Caption: “You see every action before it lands.”

4. **0:45–1:05 — The approval pause**
   Agent attempts a form submit. Matcha shows an **in-browser approval prompt**. Agent timeline stalls on `approval_denied`-ready state. Caption: “Submit / pay / sign-in waits for YOU. The agent cannot approve itself.” Click Deny once to show the stop; then (second take) click Approve to show resume.

5. **1:05–1:20 — Stop anytime**
   Press **Stop agent** in Matcha. Agent reports `stopped` and does not reconnect. Caption: “Stop ends the session. No silent retries.”

6. **1:20–1:30 — Install card**
   End screen: clawhub.ai/powerss1/skills/matcha-agent + github.com/Powerss1/matcha-agent-skill + site URL. Caption: “Free for Windows 10/11 · No telemetry · No accounts”

## Publishing checklist

- [ ] Export MP4 (H.264) + poster frame from `screenshots/newtab.png`
- [ ] Blog post (`blog-post.md`) embeds the video
- [ ] Show HN comment links the video timestamp of the approval pause
- [ ] Alt text / captions file for accessibility

## GIF recipe (if video is too heavy)

Capture shots 2–5 as a 15 s looped GIF (target < 8 MB): terminal commands left, Matcha window right, approval prompt as the final frame freeze.
