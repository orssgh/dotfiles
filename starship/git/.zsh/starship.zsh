# Apple Terminal lacks the Nerd Font glyphs; keep the default zsh prompt there.
if [[ "$TERM_PROGRAM" != "Apple_Terminal" ]]; then
  export STARSHIP_CONFIG=~/.config/starship/starship.toml
  eval "$(starship init zsh)"
fi
