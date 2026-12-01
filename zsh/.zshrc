# platform detection
if [[ "$(uname)" == "Darwin" ]]; then
    export MOVIE_DIR="$HOME/Movies"

    brew_prefix="/opt/homebrew"
    [[ -d "$brew_prefix" ]] || brew_prefix="/usr/local"

    SUGGESTIONS="$brew_prefix/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
    HIGHLIGHTS="$brew_prefix/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

    alias ls='ls -G'

elif [[ "$(uname)" == "Linux" ]]; then
    export MOVIE_DIR="$HOME/Videos"

    # debian package paths
    SUGGESTIONS="/usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
    HIGHLIGHTS="/usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

    alias ls='ls --color=auto'
fi

# prompt for loonix bs
# prompt colors: green locally, yellow over ssh, red user if root
if [[ -n "$SSH_CONNECTION" ]]; then
    HOST_COLOR="yellow"
else
    HOST_COLOR="green"
fi

PROMPT="%B%(!.%F{red}.%F{$HOST_COLOR})%n@%m%f %F{blue}%1~%f %#%b "

autoload -Uz compinit
compinit -C

zstyle ':completion:*' menu select

# aliases
alias fetch="fastfetch"
alias reload="source ~/.zshrc"
alias dotpull='git -C ~/.dotfiles pull --ff-only && stow -d ~/.dotfiles -t ~ --restow zsh git vim && source ~/.zshrc'

# yt-dlp aliases
alias yt="yt-dlp --add-metadata -i"
alias ytv="yt -P '$MOVIE_DIR' -f 'bestvideo+bestaudio/best' -o '%(extractor_key)s/%(title)s [%(id)s].%(ext)s'"
alias ytchannel="yt -P '$MOVIE_DIR' -f 'bestvideo+bestaudio/best' -o '%(extractor_key)s/Channels/%(uploader)s/%(title)s.%(ext)s'"
alias playlist="yt -P '$MOVIE_DIR' -f 'bestvideo+bestaudio/best' -o '%(extractor_key)s/Playlists/%(playlist)s/%(playlist_index)s - %(title)s.%(ext)s'"

alias yta="yt -P '$HOME/Downloads' -x -f bestaudio/best"
alias ytmp3="yt-dlp -P '$HOME/Downloads' -x --audio-format mp3 --audio-quality 0 --embed-thumbnail --add-metadata"
alias playlist3="yt-dlp -P '$HOME/Downloads' -x --audio-format mp3 --audio-quality 0 --embed-thumbnail --add-metadata -o '%(playlist)s/%(playlist_index)s - %(title)s.%(ext)s' "

# completions and highlights
source "$SUGGESTIONS" 2>/dev/null
source "$HIGHLIGHTS" 2>/dev/null

# environment paths
typeset -U path
path=($HOME/.local/bin $path)

# history
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_DUPS
