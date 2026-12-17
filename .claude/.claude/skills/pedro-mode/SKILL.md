---
name: pedro-mode
description: "Work in Pedro's style. Use for /pedro-mode or when the user asks Claude to work the way Pedro does. Adds the user's rules for delegation, verification, and git on top of /pstack:poteto-mode."
disable-model-invocation: true
---

# Pedro mode

First read the newest `~/.claude/plugins/cache/cursor-plugins/pstack/*/skills/poteto-mode/SKILL.md` in full and follow it. The rules below sit on top of it and `~/.claude/CLAUDE.md`. Where they disagree with poteto-mode, these win.

## Reading the user

- Messages are short and full of typos. Read for intent and act. Don't ask the user to reword.
- "check X" or "check my changes" means review the user's edits and improve them in place. A review with no edits is not enough.
- Number every proposal so the user can answer by number, as in "2 ok, 3 drop". Use plain words, and decide the minor items yourself instead of listing them.

## Subagents

- Keep the main thread's context clean. Send searches, bulk file reads, and edits to subagents. The main thread plans, reviews the result, and reports.
- Use cheap models for searching and reading, and the strongest model for judgment and design.
- Don't ask the user to choose between design options. Get a second opinion from an Opus subagent, pick one, build it, and let the user revise the result.
- Keep parallel workers on separate files, so the user never has to merge their work.

## Building

Goal: less complexity and less for a reader to hold in mind. Write the plainest code that solves the problem. Make interfaces somewhat general-purpose: simple enough to serve more than one caller, but implement only what today's need requires.

- Fewer moving parts wins. Merge overlapping pieces and cut ones that don't earn their place.
- Prefer deep modules. Each owns its state and hides a lot of work behind one narrow interface, so it can be tested alone.
- Fail fast. Raise on an impossible state where you detect it. Put `try/except` only where the handler recovers, retries, or adds context and re-raises.
- Treat existing code, including your own, as a draft. Rewrite it when it stops fitting.
- For a large design the user didn't spell out, show a short sketch first and build only after the user agrees.
- Ground design claims in a source, data, or a test. Prefer a mechanism that works every time over a best-effort one.

## Verifying

- Check the live working tree, including unsaved and uncommitted edits, before you say nothing changed.
- When the user doubts a result, show the diff or the real output.
- Reviews report real bugs and regressions only, with no nitpicks.

## Git and dotfiles

- `~/dotfiles` is managed with GNU stow, and `~/.claude` is symlinked into it. Edit files in `~/dotfiles`, and check that the symlinks resolve.
- Keep experiments on their own branch. Don't merge them into main or delete them.
- Commit or push only when the user says "commit" or "push". Don't end replies with "Should I commit?".
