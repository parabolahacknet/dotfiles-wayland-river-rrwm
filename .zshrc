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
# ~/.zshrc
if [[ -z "$INSIDE_EMACS" ]]; then
  alias ls='lsd'
  alias ll='lsd -la'
  alias la='lsd -a'
  alias lt='lsd --tree'
  alias cat='bat --paging=never --style=plain'
fi

# Plugins (Arch Linux)
[[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && \
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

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

# Agregar las herramientas del SDK de .NET Core
export PATH="$PATH:/home/parabola/.dotnet/tools"

emacs() {
  # Cambia el fondo de la ventana activa de Kitty a blanco y el texto a negro
  kitten @ set-colors background=white foreground=black

  # Lanza Emacs en modo terminal, pasando todos los argumentos
  command emacs -nw "$@"

  # Al salir, restaura los colores originales de Kitty
  kitten @ set-colors --reset
}

# syntax-highlighting siempre al final
[[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && \
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
