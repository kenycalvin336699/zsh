# Get this plugin's directory
0=${(%):-%N}
PLUGIN_DIR=${0:A:h}

# ---------- C / Compiler workflow aliases ----------
alias gcc-std='gcc -Wall -Wextra -std=c11 -g'
alias gcc-run='gcc -Wall -Wextra -std=c11 -g -o /tmp/a.out'
alias valg='valgrind --leak-check=full --show-leak-kinds=all'
alias gdbrun='gdb -q'

# Compile and run a single C file in one shot
crun() {
  if [ -z "$1" ]; then
    echo "Usage: crun file.c"
    return 1
  fi
  local out="/tmp/${1%.c}"
  gcc -Wall -Wextra -std=c11 -g "$1" -o "$out" && "$out"
}

# Compile with debug symbols and drop into gdb
cdbg() {
  if [ -z "$1" ]; then
    echo "Usage: cdbg file.c"
    return 1
  fi
  local out="/tmp/${1%.c}"
  gcc -Wall -Wextra -std=c11 -g "$1" -o "$out" && gdb -q "$out"
}

# ---------- Navigation ----------
alias ls='eza --icons'
alias ll='eza -l --icons --git'
alias la='eza -la --icons --git'
alias cat='bat --paging=never'
alias find='fd'
alias grep='rg'

# ---------- Git shortcuts ----------
alias gs='git status'
alias ga='git add'
alias gc='git commit -m'
alias gp='git push'
alias gl='git log --oneline --graph --decorate'

# ---------- Misc ----------
alias mkcd='foo() { mkdir -p "$1" && cd "$1" }; foo'
alias reload='source ~/.zshrc'

# ---------- Autoload functions dir (if you add files there) ----------
fpath=("$PLUGIN_DIR/functions" $fpath)

# ---------- Completions dir ----------
fpath=("$PLUGIN_DIR/completions" $fpath)
