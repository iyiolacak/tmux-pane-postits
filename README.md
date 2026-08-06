# tmux Pane Post-its for Codex CLI

The tiny missing memory layer for people running Codex CLI across many tmux
panes.

## The Codex CLI pain point

**Browsing Codex threads is not for the human brain.**

You are trying to get back to one feature. You know the work exists somewhere
in your tmux session, but there are 20 or 30 Codex CLI panes and every one is a
long conversation. So you brute-force read giant blocks of terminal text,
one pane after another, trying to recover the thread you actually wanted.

That is the real problem: not losing a pane, but losing the sentence that tells
you where to pick up.

You need to remember: **which thread was mine, what had I already decided, and
what was I supposed to do next?**

Automatic Codex thread titles do not solve that. They add noise to a surface
where you already name your own panes. A pane title tells you which workspace
you opened; it does not tell Future You the one sentence that gets you moving
again. If you do not look back, you are lowkey cooked.

Pane Post-its solve that narrow problem. Press one key, leave a short note on
the focused Codex pane, and keep the note invisible until you need it. Name a
live Codex pane and it also saves that exact local Codex session ID. Later, the
wall jumps to a live pane or reopens a closed saved thread in a new 50/50 split,
with its note and color back in place. The note belongs to that pane—not to
every pane with the same `muzluk` or `codex` title.

No AI naming hook is involved. No transcript is parsed. No background process
tries to summarize your conversations while you work. The session ID is read
only from the filename of Codex's already-open local rollout file when you
explicitly name a pane.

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

### Let a coding agent install it

If you do not want to run a repository shell script, copy this prompt into
Codex or another local coding agent. It tells the agent to inspect the source,
preserve your tmux setup, install only the two required files, and validate the
focused-pane behavior.

```text
Install tmux Pane Post-its from:
https://github.com/iyiolacak/tmux-pane-postits

Do not execute install.sh. Inspect README.md, LICENSE,
bin/tmux-pane-postits, and tmux/tmux-pane-postits.conf first.

Check tmux 3.3+, Python 3, and fzf. Ask before installing a missing dependency.
Inspect my existing tmux configuration and preserve my prefix, unrelated
settings, and sessions. Warn me before resolving any keybinding or
pane-border-format conflict.

Install bin/tmux-pane-postits as ~/.local/bin/tmux-pane-postits with mode 755.
Install tmux/tmux-pane-postits.conf under my XDG tmux config directory with
mode 644. Back up ~/.tmux.conf, then add one non-duplicated source-file line for
the installed config after my other pane-border configuration. Reload the
running tmux server without restarting or killing any sessions.

Validate Python syntax, tmux config loading, all six bindings, pane-private
notes, and Prefix+P overriding a shell title such as "muzluk". Do not add hooks,
background processes, services, telemetry, transcript parsing, or AI calls. Do
not print or delete existing notes. Report every changed file, backup,
conflict, validation result, and the extension shortcuts only.
```

The expanded, stricter version is in
[AGENT_INSTALL_PROMPT.md](AGENT_INSTALL_PROMPT.md).

### Install with the included script

```sh
git clone https://github.com/iyiolacak/tmux-pane-postits.git
cd tmux-pane-postits
./install.sh
```

Add this once to `~/.tmux.conf`:

```tmux
source-file ~/.config/tmux/tmux-pane-postits.conf
```

Reload tmux after installation by running:

```sh
tmux source-file ~/.tmux.conf
```

## Keys

`Prefix` is tmux's prefix key (often `Ctrl+B`; the example setup uses `Ctrl+A`).

| Key | What it does |
| --- | --- |
| `Prefix + m` | Open this pane's post-it directly in edit mode. |
| `Prefix + M` | The same editor, retained as a compatibility alias. |
| `Prefix + w` | Search threads and post-its; Enter jumps or resumes a saved Codex thread in a new split. |
| `Prefix + C` | Paint a strong semantic priority ribbon on this pane. |
| `Prefix + r` | Open a blank, safe pane label prompt and save a live Codex thread with it. |
| `Prefix + P` | The same pane-name action, retained as an alias. |
| `Prefix + v` | Move this pane into another window or a new window without restarting it. |
| `Prefix + ?` | Show the key map. |

The built-in editor behaves like a small native terminal text field. It always
opens in edit mode with the cursor ready:

- Ctrl+Left/Right or Alt+B/F jumps by word.
- Ctrl+Backspace, Ctrl+Shift+Backspace, Ctrl+W, or Alt+Backspace deletes the
  previous word when the terminal exposes that modifier.
- Ctrl+Delete or Alt+D deletes the next word.
- Arrows, Home/End, Backspace, Delete, Ctrl+A/E, Ctrl+K/U, and soft wrapping
  work as expected.
- Enter creates a real line break; Ctrl+S saves; Esc, Ctrl+C, or `Prefix + m`
  closes without saving.

Saving an empty existing note removes it while retaining a local recovery copy.

In the thread wall, Ctrl+E edits a live thread's post-it. Ctrl+D forgets only
the local saved-thread bookmark; it never deletes Codex history or your note.

## Pane flags

The selected flag is deliberately loud: a saturated badge plus a matching pane
label. `Prefix + r` controls that label directly through a small popup (`Prefix
+ P` remains an alias), so
spaces work and it stays visible even if your shell keeps restoring a title such
as `muzluk`. The amber dot means the pane also has a post-it.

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

Notes, colors, and named-thread bookmarks are stored locally in:

```text
~/.local/share/tmux-pane-notes/
```

The live tmux pane identity is used while tmux is running. A named live Codex
pane additionally gets its exact UUID as a durable local key, so its note and
color follow it into a later `codex resume` split. Other panes still use exact
session/window/pane coordinates—never pane titles—so identical titles cannot
leak a post-it into another pane. Thread discovery happens only when you name a
pane or open the wall: no hooks, polling, or background process.

## Uninstall

```sh
./uninstall.sh
```

Then remove the `source-file` line from `~/.tmux.conf`.

## License

MIT. See [LICENSE](LICENSE).
