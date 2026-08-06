# Changelog

## 0.3.1 — 2026-08-06

- Made `Prefix + r` the primary pane-name action and retained `Prefix + P` as
  its alias; it replaces the unused config-reload binding.

## 0.3.0 — 2026-08-06

- `Prefix + m` now also dismisses its already-open editor, so the key behaves
  like a fast open/close toggle while preserving ordinary Ctrl+A-to-line-start.
- `Prefix + P` now captures and locally saves the exact live Codex session ID
  when a pane is named, without reading a transcript or installing a hook.
- Upgraded `Prefix + w` into a thread wall: it searches named live and closed
  Codex threads alongside ordinary post-its, and resumes closed threads in an
  adaptive 50/50 split with their post-it and pane color restored.
- Added `Prefix + v` to move the current pane into another tmux window or a
  new window without restarting its process.

## 0.2.0 — 2026-08-06

- Open `Prefix + m` directly in the built-in editor instead of a read-only
  overlay; `Prefix + M` remains an alias.
- Added soft-wrapped multiline editing with safe save and cancel behavior.
- Added Ctrl/Alt word navigation, backward-word deletion, forward-word
  deletion, punctuation-aware boundaries, and cross-line behavior.
- Added legacy and extended-terminal handling for Ctrl+Backspace and
  Ctrl+Shift+Backspace word deletion.
- Added native pane-name editing so terminal escape sequences never become
  label text.
- Reduced the terminal Esc disambiguation window so closing feels immediate
  without sacrificing Alt-based word controls.

## 0.1.1 — 2026-08-05

- Added a dedicated one-line quick composer for `Prefix + m`.
- Kept the full editor behind `Prefix + M` for longer notes.
- Added explicit Enter-to-save and Ctrl+C-to-cancel guidance.

## 0.1.0 — 2026-08-05

- Focused-pane local post-its with a searchable wall.
- Strong semantic pane flags, including `COOKED`, `LOW`, and `PARKED`.
- No lifecycle hooks, background refreshes, AI calls, or transcript parsing.
- Exact pane-coordinate restore matching; pane titles are never used as identity.
