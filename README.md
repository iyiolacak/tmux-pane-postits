# tmux Pane Post-its for Codex CLI

The tiny missing memory layer for people running Codex CLI across many tmux
panes.

## The Codex CLI pain point

Codex CLI users do not usually lose a thread because tmux lost the pane. They
lose it because every pane contains a huge conversation.

You come back after a break and have to read giant blocks of terminal text just
to answer: **which thread was mine, what had I already decided, and what was I
supposed to do next?**

Automatic Codex thread titles do not solve that. They add noise to a surface
where you already name your own panes. A pane title tells you which workspace
you opened; it does not tell Future You the one sentence that gets you moving
again. If you do not look back, you are lowkey cooked.

Pane Post-its solve that narrow problem. Press one key, leave a short note on
the focused Codex pane, and keep the note invisible until you need it. The note
belongs to that pane—not to every pane with the same `muzluk` or `codex` title.

No AI naming hook is involved. No transcript is parsed. No background process
tries to summarize your conversations while you work.

> This is a small personal terminal QoL project, shared as-is. It is not an
> official tmux feature or supported product. Use it at your own risk; the
> author accepts no responsibility for lost notes, broken configuration, or
> anything that happens after installation. Read the scripts before running
> them and keep your own backups.

## What it looks like

The note overlay stays attached to the focused pane and keeps the pane itself
quiet:

![Focused pane post-it overlay](assets/post-it-overlay.png)

Color coding is an explicit attention system, including negative states such
as `LOW` and `PARKED`:

![Pane color picker](assets/color-picker.png)

The selected state becomes a high-contrast ribbon directly on the pane border:

![COOKED pane ribbon](assets/pane-ribbon.png)

## Install

Requirements: tmux 3.3+, Python 3, and `fzf` for the wall and color picker.

```sh
git clone https://github.com/YOUR-USER/tmux-pane-postits.git
cd tmux-pane-postits
./install.sh
```

Add this once to `~/.tmux.conf`:

```tmux
source-file ~/.config/tmux/tmux-pane-postits.conf
```

Reload tmux with `Prefix + r` or run:

```sh
tmux source-file ~/.tmux.conf
```

## Keys

`Prefix` is tmux's prefix key (often `Ctrl+B`; the example setup uses `Ctrl+A`).

| Key | What it does |
| --- | --- |
| `Prefix + m` | Quick-compose a one-line post-it, or browse the existing one. |
| `Prefix + M` | Open the full editor for longer notes. |
| `Prefix + w` | Open the searchable post-it wall; Enter jumps to that pane. |
| `Prefix + C` | Paint a strong semantic priority ribbon on this pane. |
| `Prefix + P` | Rename the current pane with a blank prompt. |
| `Prefix + ?` | Show the key map. |

The quick composer uses normal readline editing: type, press Enter to save, or
press Ctrl+C to cancel. No Nano or Vim commands are involved in the common
path. Inside an existing post-it: `e` opens the full editor, `c` changes color,
`d` removes it with a confirmation, and `q` closes. Removed notes are retained
in the local recovery folder rather than being destroyed.

For long notes, `M` uses your `$VISUAL` or `$EDITOR` choice. Set `VISUAL=nvim`
if you prefer it over Nano.

## Pane flags

The selected flag is deliberately loud: a saturated badge plus a matching pane
title. The amber dot means the pane also has a post-it.

| Flag | Meaning |
| --- | --- |
| `COOKED` | If you don't look back, you're lowkey cooked. |
| `SOON` | Come back soon. |
| `FOCUS` | Main work. |
| `CREATE` | Creative or visual work. |
| `RESEARCH` | Reference or investigation. |
| `READY` | Stable and good to go. |
| `WAITING` | Blocked on something else. |
| `LOW` | Not important. |
| `PARKED` | Do not spend attention here. |

## Privacy and persistence

Notes and colors are stored locally in:

```text
~/.local/share/tmux-pane-notes/
```

The live tmux pane identity is used while tmux is running. After a tmux restore,
the note is matched only to its exact session/window/pane coordinate—never by
pane title—so identical titles cannot leak a post-it into another pane.

## Uninstall

```sh
./uninstall.sh
```

Then remove the `source-file` line from `~/.tmux.conf`.

## License

MIT. See [LICENSE](LICENSE).
