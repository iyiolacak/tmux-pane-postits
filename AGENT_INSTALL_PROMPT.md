# Agent installation prompt

Copy and paste the prompt below into Codex or another coding agent that can
inspect and edit your local files.

```text
Install tmux Pane Post-its from this repository:
https://github.com/iyiolacak/tmux-pane-postits

Do not execute install.sh. I want you to inspect the project and perform the
small installation yourself so I can review exactly what changes.

Before changing anything:
1. Inspect README.md, LICENSE, bin/tmux-pane-postits, and
   tmux/tmux-pane-postits.conf from the repository.
2. Confirm that the repository contains a local Python runtime plus tmux
   configuration, with no hooks, background service, transcript parsing, AI
   calls, telemetry, or network activity at runtime.
3. Check my tmux version and whether python3 and fzf are available. tmux 3.3+
   and Python 3 are required; fzf is required for the wall and color picker.
   If a dependency is missing, tell me and ask before installing packages.
4. Inspect my existing ~/.tmux.conf and any sourced tmux configuration. Preserve
   my prefix, keybindings, status line, and unrelated settings. Point out any
   conflicts with Prefix+m, Prefix+M, Prefix+w, Prefix+C, Prefix+r, Prefix+P, Prefix+v, Prefix+?, or
   pane-border-format before replacing those bindings or that format.

Then install it without running repository shell scripts:
1. Put bin/tmux-pane-postits at ~/.local/bin/tmux-pane-postits with mode 755.
2. Put tmux/tmux-pane-postits.conf at
   ${XDG_CONFIG_HOME:-$HOME/.config}/tmux/tmux-pane-postits.conf with mode 644.
3. Add exactly one idempotent source-file line to ~/.tmux.conf, after other pane
   border configuration so this extension owns its ribbon:
   source-file ~/.config/tmux/tmux-pane-postits.conf
   If XDG_CONFIG_HOME changes that path, use the actual absolute config path.
4. Back up ~/.tmux.conf before editing it. Do not overwrite the whole file and
   do not duplicate the source-file line.
5. Reload the configuration in the running tmux server. Do not restart or kill
   my tmux sessions.

Validate the result:
1. Confirm the installed runtime is executable and passes a Python syntax
   check.
2. Confirm tmux can source the installed config without errors.
3. Confirm all seven bindings exist and still use my current tmux prefix.
4. Verify Prefix+P changes the extension's explicit visible pane label, even
   when the shell's native pane title is something like "muzluk".
5. Verify a note created with Prefix+m is attached only to the focused pane and
   does not appear on another pane with the same title.
6. Verify naming a live Codex pane saves only its exact local session UUID and
   that Prefix+w can resume a closed saved thread in a new split.
7. Verify no tmux hooks, cron entries, services, or background processes were
   added.

Do not expose or print my existing note contents. Notes must remain local under
~/.local/share/tmux-pane-notes with private permissions. Do not delete existing
notes or colors if this is an upgrade.

At the end, report:
- every file created or changed;
- any backup created;
- dependency or keybinding conflicts;
- validation results;
- the extension shortcuts only.
```
