# Historial
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS
setopt HIST_IGNORE_SPACE

# Estrategia de auto sugerencias
ZSH_AUTOSUGGEST_STRATEGY=(match_prev_cmd history)
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=40

# Completado
autoload -Uz compinit
compinit

# Alias
if [[ -z "$INSIDE_EMACS" ]]; then
    alias ls='lsd'
    alias ll='lsd -la'
    alias la='lsd -a'
    alias lt='lsd --tree'
fi

# En Arch Linux es bat
if command -v bat &>/dev/null; then
    alias cat='bat --paging=never --style=plain'
# En Kali Linux es batcat
elif command -v batcat &>/dev/null; then
    alias cat='batcat --paging=never --style=plain'
fi

# Plugins para zsh
# Ruta en Arch Linux
if [[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
    source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
# Ruta en Kali Linux
elif [[ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
    source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

# Starship
# Iniciar Starship solo si no estamos bajo el shell interno de Emacs
if [[ "$TERM" != "dumb" && -z "$INSIDE_EMACS" ]]; then
  eval "$(starship init zsh)"
fi

# Cambiar el editor de texto por defecto de ranger
export EDITOR="emacs -nw"

# Cambiar el editor de texto por defecto de sudoedit
export SUDO_EDITOR="emacs -nw"

# Cargo
export PATH="$HOME/.cargo/bin:$PATH"

# Agregar las herramientas del SDK de .NET Core en Arch Linux (incluye el comando "dotnet")
export PATH="$PATH:$HOME/.dotnet/tools"

# Agregar el comando "dotnet" en Kali Linux 
export PATH="$PATH:$HOME/.dotnet"

emacs() {
    if [[ -n "$KITTY_WINDOW_ID" ]]; then
	# Cambia el fondo de la ventana activa de Kitty a blanco y el texto a negro
	kitten @ set-colors background=white foreground=black
	# Lanza Emacs en modo terminal, pasando todos los argumentos
	command emacs -nw "$@"
	# Al salir, restaura los colores originales de Kitty
	kitten @ set-colors --reset
    else
	# Lanza Emacs en modo terminal, pasando todos los argumentos
	command emacs -nw "$@"
    fi
}

# syntax-highlighting siempre al final
# Ruta en Arch Linux
if [[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
    source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
# Ruta en Kali Linux
elif [[ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
    source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi
