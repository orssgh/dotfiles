# Apple Terminal lacks the Nerd Font glyphs; keep plain ls there.
if [[ "$TERM_PROGRAM" != "Apple_Terminal" ]]; then
  export EZA_CONFIG_DIR="$HOME/.config/eza"

  alias ls='eza --icons'
  alias ll='eza --icons -l'
  alias la='eza --icons -a'
  alias lla='eza --icons -la'
  alias lt='eza --icons --tree'
  alias lta='eza --icons --tree -a'
fi
