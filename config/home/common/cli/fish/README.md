# Fish

## Aliases

Aliases can be defined from anywhere within the configs. List the enabled aliases using the REPL by
accessing `home-<username>-<hostname>.programs.fish.shellAliases`.

## Keybindings

### Builtins

These are keybinds built into fish that I find useful.

- alt-l - runs `ls` in the current directory or the directory written in the command line
- alt-s - prepends current or last comand with `sudo`
- f1 - opens man page for current command
- alt-e - opens the current command line in $EDITOR

### Custom

- alt-a - runs zoxide's `zi/cdi` to interactively cd into a directory
- ctrl-c - deletes the current line
- alt-shift-f - resumes latest background job
- alt-shift-j - lists background jobs
- alt-shift-p - runs a command and page its output
- ctrl-q - quits fish
- alt-shift-s - quickly navigate to the directories you have visited before
- alt-shift-z - cd into previous directory (`cd -`)
- alt-h - runs tldr for the command under the cursor
- alt-t - runs type for the command under the cursor
- alt-q - gets the help for the command under the cursor by running it with --help or -h

### [fzf.fish](https://github.com/PatrickF1/fzf.fish)

- ctrl-alt-e - search a file and view/edit it in $EDITOR
