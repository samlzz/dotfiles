# zsh shortcuts

Source of truth for the `Ctrl-x ?` cheatsheet (see `conf.d/keybinds.zsh`).
`C-` is Ctrl, `M-` is Alt. One `##` heading per category, one table per
category: the popup reads every table row of this file.

## Movement

| Key | Action |
|---|---|
| `C-a` / `C-e` | start / end of line |
| `M-f` / `M-b` (or `C-Left` / `C-Right`) | one word forward / back |
| `C-x C-x` | jump between cursor and last mark |

## Deleting

| Key | Action |
|---|---|
| `C-w` | delete word before cursor |
| `C-x w` | delete word after cursor |
| `C-x D` | delete from cursor to end of line |
| `C-x d d` | delete the whole line |
| `C-u` | delete the whole line |
| `C-y` | paste back what any of the above deleted |

## Undo/redo

| Key | Action |
|---|---|
| `C-_` / `C-x u` | undo |
| `C-x r` | redo |

## History

| Key | Action |
|---|---|
| `C-r` | search history with fzf |
| `M-.` | last argument of previous command, repeat to go back |
| `C-q` | park the current command, run another, it comes back |

## fzf

| Key | Action |
|---|---|
| `C-t` | pick files, insert on the line |
| `M-c` | pick a directory and cd into it |

## Autosuggestions

| Key | Action |
|---|---|
| `C-e` / `Right` | accept the whole grey suggestion |
| `M-f` | accept only the next word |

## Clipboard

| Key | Action |
|---|---|
| `C-x c` | copy the line |
| `C-x x` | cut the line |
| `C-x p` | paste the clipboard at the cursor |

## Tools

| Key | Action |
|---|---|
| `C-g` | edit the line in $EDITOR |
| `C-x h` | man page of the command being typed |
| `M-'` | wrap the whole line in quotes |
| `C-l` | clear the screen, keep the line |
| `C-x ?` | open this cheatsheet |
