# Changelog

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
