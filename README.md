# Figma Agent Memory

Give Figma's AI agent a **persistent memory** so it stops repeating the same basic mistakes - accessibility, design-system rules, naming - in every new chat.

No app, no browser extension. One OS-level text expander that works in **both** the Figma web app and the Figma desktop app.

---

## The problem

Figma's agent (beta) is stateless. Each chat starts cold, so it re-makes the same mistakes: low contrast, tiny touch targets, detached components, unnamed layers. You correct it, the correction evaporates, and next chat you correct it again.

## The insight

Figma already ships the *content* half of the fix: **[Skills](https://help.figma.com/hc/en-us/articles/40283639496599)** - Markdown files of rules you invoke with a slash command like `/follow-ds-guidelines`. They run server-side, so they work on web **and** desktop.

What Skills *don't* do:

- **Persist** - you have to type `/skill` manually at the start of every single chat.
- **Learn** - your corrections never flow back into the rules.

This repo closes the first gap, cheaply.

## How it works

```
   your rules  ──►  Espanso (OS-level text expander)  ──►  auto-inserted into
   (this repo)      fires in ANY app: browser + desktop      every agent chat
```

You type a 4-character trigger (`;fig`); Espanso expands it into your rules (or a `/skill` invocation). Because Espanso runs at the OS level, it works everywhere a browser extension can't - including the desktop Electron app.

---

## Quick install (macOS)

Requires [Homebrew](https://brew.sh). Paste this whole block into Terminal:

```bash
brew install --cask espanso
espanso service register
mkdir -p "$HOME/Library/Application Support/espanso/match"
cp "$(pwd)/espanso/figma.yml" "$HOME/Library/Application Support/espanso/match/figma.yml" 2>/dev/null || \
cat > "$HOME/Library/Application Support/espanso/match/figma.yml" <<'YAML'
matches:
  - trigger: ";fig"
    replace: |
      Before you start, follow these rules for this design:
      - WCAG AA: 4.5:1 contrast for text, 3:1 for large text and UI
      - Touch targets at least 44x44px
      - Name every layer; use design-system components, never detached copies
      - Every image or icon needs a text alternative
      - Stick to the 8px spacing grid
YAML
espanso start 2>/dev/null || espanso restart
echo "Almost done: grant Accessibility to Espanso in System Settings > Privacy & Security > Accessibility, then type ;fig in any app."
```

**One manual step macOS forces on you:** Espanso injects keystrokes, so it needs the **Accessibility** permission. The first time you type `;fig` and nothing happens, open **System Settings → Privacy & Security → Accessibility** and turn on Espanso.

Test it: open the Figma agent, type `;fig`, then your request.

---

## Customize your memory

Edit `espanso/figma.yml` (or the installed copy) and put your own repeated corrections in the `replace:` block. That list *is* your agent's memory - grow it every time you catch a mistake.

### Two variants

`espanso/figma.yml` ships with both:

| Variant | What it inserts | When to use |
|---|---|---|
| **Inline rules** (default) | your rules as plain text | Always works. No Figma Skill needed, no dependence on how the slash menu behaves. |
| **Slash token** (commented) | `/follow-ds-guidelines ` | Cleaner, but only works if Figma binds a *literal* `/name` in the message. **Test first** (below). |

### Test before trusting the slash token

Figma's slash commands usually bind through an interactive **autocomplete menu**, not by parsing raw text. So a pasted `/follow-ds-guidelines` might land as literal text and do nothing.

Test once by hand: type `/follow-ds-guidelines` + Enter in the agent.
- **It invokes the skill** → switch to the slash-token variant in `figma.yml`, and publish `skills/follow-ds-guidelines.md` to your Figma team library.
- **It's just text** → keep the inline-rules default.

---

## The Figma Skill (optional, but recommended for teams)

`skills/follow-ds-guidelines.md` is a ready-to-publish [Figma Skill](https://help.figma.com/hc/en-us/articles/40283639496599). Upload it in the agent's chat sidebar and publish it to your team's shared library so everyone gets the `/follow-ds-guidelines` command. Then the expander just types the short token.

---

## Windows / Linux

Espanso is cross-platform; only the config path changes.

- **Linux:** `~/.config/espanso/match/figma.yml`
- **Windows:** `%APPDATA%\espanso\match\figma.yml`

Install per the [Espanso docs](https://espanso.org/install/), drop `espanso/figma.yml` at the path above, run `espanso restart`.

---

## Share it

Anyone can `git clone` this, run the macOS block (or the Windows/Linux equivalent), edit the rules, and get the same persistent memory. The rules live in one file - fork it, commit your team's conventions, done.

## What's not built yet

**Learning from corrections** (JOB 2): watch the chat, and when you correct the agent, append that lesson to the rules automatically. That needs a browser extension (web only) and is the genuinely hard, defensible part. This repo is JOB 1 - always-on invocation - which gets you most of the value for none of the code.

## License

MIT - see [LICENSE](LICENSE).
