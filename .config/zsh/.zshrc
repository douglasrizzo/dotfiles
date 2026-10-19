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
# direnv
eval "$(direnv hook zsh)"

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
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"
eval $(uv generate-shell-completion zsh)

# Point SSH agent to the GPG agent
export SSH_AUTH_SOCK=$(gpgconf --list-dirs agent-ssh-socket)

# opencode
export PATH=$HOME/.opencode/bin:$PATH

# The next line updates PATH for the Google Cloud SDK.
if [ -f "$HOME/Downloads/google-cloud-sdk/path.zsh.inc" ]; then . "$HOME/Downloads/google-cloud-sdk/path.zsh.inc"; fi

# The next line enables shell command completion for gcloud.
if [ -f "$HOME/Downloads/google-cloud-sdk/completion.zsh.inc" ]; then . "$HOME/Downloads/google-cloud-sdk/completion.zsh.inc"; fi
export PATH="$PATH:$HOME/development/flutter/bin"
