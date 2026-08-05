# Reddit launch draft

**Title:** I made tmux post-its because rereading 20 panes to remember where I was was ruining me

I keep a ridiculous number of tmux panes open. The annoying part was not the
layout—it was returning to one later and having to reread a huge Codex / terminal
thread just to recover the one thing Future Me needed to know.

So I made `tmux-pane-postits`:

- `Prefix + m` opens a private note attached to the focused pane
- `Prefix + w` gives me a searchable wall of those notes and jumps directly back
- `Prefix + C` paints a loud priority ribbon: `COOKED`, `FOCUS`, `LOW`, `PARKED`, etc.
- no hooks, no background refresh, no AI calls, no transcript scraping

The important constraint: notes are pane-private. Same title in ten panes does
not mean the note leaks into all ten.

It is a tiny Python + tmux config project, MIT licensed:

`https://github.com/YOUR-USER/tmux-pane-postits`

I would love feedback from people who live in tmux and have the same "which one
of these 30 panes was the important one?" problem.
