export PATH=$PATH:/usr/local/git/bin:/usr/local/bin:/opt:
HISTFILE=~/.zsh_history
HISTSIZE=1000
SAVEHIST=1000
# starship
eval "$(starship init zsh)"
# zsh
## case-insensitive (uppercase from lowercase) completion
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /usr/share/fzf/key-bindings.zsh
source /usr/share/zsh/plugins/fzf-tab/fzf-tab.plugin.zsh
autoload -U compinit; compinit

alias ls='eza'
alias la='eza -a'
alias ll='eza -lh'
alias lr='eza -lR'

# Jenv
export PATH="$HOME/.jenv/bin:$PATH"
eval "$(jenv init -)"
# Tomcat
export TOMCAT_HOME=~/tomcat9
export PATH=$TOMCAT_HOME/bin:$PATH

# pnpm
export PNPM_HOME="/home/lucius/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# Interactively delete history entries with fzf (-a for all sessions).
function smite() {
    setopt LOCAL_OPTIONS ERR_RETURN PIPE_FAIL

    local opts=( -I )
    if [[ $1 == '-a' ]]; then
        opts=()
    elif [[ -n $1 ]]; then
        print >&2 'usage: smite [-a]'
        return 1
    fi

    fc -l -n $opts 1 | \
        fzf --no-sort --tac --multi | \
        while IFS='' read -r command_to_delete; do
            printf 'Removing history entry "%s"\n' $command_to_delete
            local HISTORY_IGNORE="${(b)command_to_delete}"
            fc -W
            fc -p $HISTFILE $HISTSIZE $SAVEHIST
        done
}
___MY_VMOPTIONS_SHELL_FILE="${HOME}/.jetbrains.vmoptions.sh"; if [ -f "${___MY_VMOPTIONS_SHELL_FILE}" ]; then . "${___MY_VMOPTIONS_SHELL_FILE}"; fi
export PATH="$HOME/.local/bin:$PATH"

# Moshi / mobile SSH truecolor hint; preserve the client-provided TERM.
if [[ -n "$SSH_TTY" && -z "$COLORTERM" ]]; then
  export COLORTERM=truecolor
fi
