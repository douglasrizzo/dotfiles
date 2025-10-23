#!/usr/bin/env zsh

# start tmux first thing
# if [ -x "$(command -v tmux)" ] && [ -n "${DISPLAY}" ] && [ -z "${TMUX}" ]; then
#     exec tmux new-session -A -s ${USER} >/dev/null 2>&1
# fi

# point ~/.zsh_history to an XDG compliant location
# must do before mcfly
export HISTFILE="$XDG_STATE_HOME"/zsh/history
mkdir -p $(dirname $HISTFILE)

# Antigen
source /usr/share/zsh/share/antigen.zsh
antigen use oh-my-zsh
antigen bundle git
antigen bundle zsh-users/zsh-syntax-highlighting
antigen bundle zsh-users/zsh-autosuggestions
antigen theme spaceship-prompt/spaceship-prompt
antigen apply

# Carapace
export CARAPACE_BRIDGES='zsh,inshellisense' # optional
zstyle ':completion:*' format $'\e[2;37mCompleting %d\e[m'
source <(carapace _carapace)
zstyle ':completion:*:git:*' group-order 'main commands' 'alias commands' 'external commands'

# zoxide
eval "$(zoxide init zsh)"
# mcfly
eval "$(mcfly init zsh)"
# keychain
eval "$(keychain --eval id_rsa -q)"

# Numpad Enter, when NumLock is turned off
bindkey -s "^[OM" "^M"

# Ctrl+Backspace to delete a word before the cursor
bindkey '^H' backward-delete-word

# Ctrl+Delete and Alt+Delete to delete a word after the cursor
bindkey '5~' delete-word
bindkey '3~' delete-word

# To customize prompt, run `p10k configure` or edit ~/.config/zsh/.p10k.zsh.
[[ ! -f ${ZDOTDIR:-~}/.p10k.zsh ]] || source ${ZDOTDIR:-~}/.p10k.zsh

# source private file if it exists
[[ -f $HOME/Documents/zshrc_private.sh ]] && source $HOME/Documents/zshrc_private.sh

alias cat=bat
alias ls=eza

. "$HOME/.local/share/../bin/env"

eval $(uv generate-shell-completion zsh)
