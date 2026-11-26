if status is-interactive

# Establece una serie de alias utiles
alias update="sudo xbps-install -Syu && flatpak update"
alias installpkg="sudo xbps-install"
alias removepkg="sudo xbps-remove"
alias searchpkg="sudo xbps-query -Rs"

# Establece la variable de bienvenida con nada
set -U fish_greeting ""

# Autoarranque de Katifetch
clear && katifetch

end

