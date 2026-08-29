# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# ================= History =================
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS

# ================= Core options =================
setopt AUTO_CD
setopt CORRECT
setopt EXTENDED_GLOB
setopt GLOB_DOTS
autoload -Uz compinit && compinit

# ================= Plugin dir =================
ZSH_PLUGIN_DIR="$HOME/.config/zsh/plugins"

# ================= Completions (load before compinit-heavy plugins) ====
fpath=("$ZSH_PLUGIN_DIR/zsh-completions/src" $fpath)

# ================= Your custom plugin =================
source "$ZSH_PLUGIN_DIR/my-plugin/my-plugin.plugin.zsh"

# ================= Autosuggestions =================
source "$ZSH_PLUGIN_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh"
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=8"
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# ================= fzf =================
[ -f /usr/share/fzf/key-bindings.zsh ] && source /usr/share/fzf/key-bindings.zsh
[ -f /usr/share/fzf/completion.zsh ] && source /usr/share/fzf/completion.zsh

# ================= zoxide (smarter cd) =================
eval "$(zoxide init zsh)"
alias cd='z'

# ================= Prompt (simple, no theme needed) =================
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats ' (%b)'
setopt PROMPT_SUBST
PROMPT=$'\n \n%F{cyan}%1~%f%F{yellow}${vcs_info_msg_0_}%f \n %F{green}❯%f '

# ================= Syntax highlighting (MUST BE LAST) =================
source "$ZSH_PLUGIN_DIR/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

autoload -Uz vcs_info
setopt PROMPT_SUBST

_first_prompt=1

_get_folder_icon() {
  local dir_name="${PWD:t}"
  case "$dir_name" in
    "$USER"|"root")
      print $'\uf015'
      ;;
    Downloads)
      print $'\uf019'
      ;;
    Documents)
      print $'\uf0219'
      ;;
    Videos|Movies)
      print $'\uf03d'
      ;;
    Music)
      print $'\uf025'
      ;;
    Pictures)
      print $'\uf03e'
      ;;
    Desktop)
      print $'\uf108'
      ;;
    *)
      if [[ "$PWD" == "$HOME" ]]; then
        print $'\uf015'
      else
        print $'\uf07b'
      fi
      ;;
  esac
}

precmd() {
  vcs_info

  if [[ -z "$_first_prompt" ]]; then
    print ""
  else
    _first_prompt=
  fi

  local arch_icon=$'\uf303'
  local folder_icon="$(_get_folder_icon)"
  local git_icon=$'\uf418'

  local dir_name="%1~"
  local dir_plain="${(%)dir_name}"

  local git_plain=""
  if [[ -n "$vcs_info_msg_0_" ]]; then
    git_plain="   ${git_icon}  ${vcs_info_msg_0_}"
  fi

  local dirty_plain=""
  if [[ -n $(git status --porcelain 2>/dev/null) ]]; then
    local count=$(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')
    dirty_plain="  !${count}"
  fi

  local time_str="${(%)$(print -P '%D{%I:%M:%S %p}')}"

  local left_plain="${arch_icon}   ${folder_icon}  ${dir_plain}${git_plain}${dirty_plain}"
  local time_plain="${time_str}"

  local left_len=${#left_plain}
  local time_len=${#time_plain}
  local term_width=$COLUMNS
  local dots_count=$(( term_width - left_len - time_len - 12 ))
  (( dots_count < 1 )) && dots_count=1
  local dots_plain="${(l:$dots_count::.:)}"

  local left_colored="%F{51}${arch_icon}%f   %F{36}${folder_icon}%f  %F{229}${dir_plain}%f"
  if [[ -n "$git_plain" ]]; then
    left_colored+="   %F{35}${git_icon}%f  %F{35}${vcs_info_msg_0_}%f"
  fi
  if [[ -n "$dirty_plain" ]]; then
    left_colored+="  %F{124}${dirty_plain}%f"
  fi

  local time_colored="%F{51}${clock_icon}%f  %F{51}${time_str}%f"
  local dots_colored="%F{237}${dots_plain}%f"

  PROMPT_LINE1="%F{237}╭─%f  ${left_colored}  ${dots_colored}  ${time_colored}"
  PROMPT_LINE2="%F{237}╰─%F{green}❯%f "
}

PROMPT='${PROMPT_LINE1}
${PROMPT_LINE2}'

zstyle ':vcs_info:git:*' formats 'main'

# Created by `pipx` on 2026-08-10 06:03:38
export PATH="$PATH:/home/keny/.local/bin"

