#!/bin/bash

#==LISTA-DE-PAQUETES/HERRAMIENTAS-MISCELANEOS==#
sudo xbps-install -S nano fastfetch git curl wget htop btop cava tty-clock openjdk21-jre flatpak tailscale papirus-icon-theme zip unzip 7zip dialog android-tools fish

#==LISTA-DE-REPOSITORIOS==#
sudo xbps-install -S void-repo-nonfree
sudo xbps-install -S void-repo-multilib
sudo xbps-install -S void-repo-multilib-nonfree
sudo xbps-install -Syu
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

#==LISTA-DE-PAQUETES==#
# Desde XBPS :
sudo xbps-install kitty steam telegram-desktop strawberry obs libresprite kdenlive filezilla virt-manager qemu krita vlc

# Desde Flatpak :
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install  discord vscodium obsidian retroarch portproton protonplus Sober gearlever rnote gimp nicotine transmission flatseal org.kde.Platform/x86_64/6.10
flatpak remote-add --user --if-not-exists freesmlauncher https://flatpak.freesmlauncher.org/freesmlauncher.flatpakrepo
flatpak install --user freesmlauncher org.freesmlauncher.FreesmLauncher

# Librerias y Drivers de 32-bits de Steam :
sudo xbps-install -Syu libgcc-32bit libstdc++-32bit libdrm-32bit libglvnd-32bit mesa-dri-32bit mesa-vulkan-intel mesa-vulkan-intel-32bit vulkan-loader-32bit

# Habilita el Servicio de Tailscale :
sudo ln -s /etc/sv/tailscaled/ /var/service/

# Habilita los Servicios de VirtManager :
sudo ln -s /etc/sv/libvirt /var/service/
sudo ln -s /etc/sv/virt* /var/service/

#==INSTALA-COSAS==#
# Instala Katifetch
git clone https://github.com/ximimoments/katifetch
cd katifetch/
bash install.sh
cd ..

# Copia el archivo de configuracion de Kitty
cp -r config/kitty ~/.config
cp config/fish/config.fish ~/.config/fish/

# Establece Fish como sh Predeterminada
chsh -s $(which fish)

fish << 'EOF'
# Instala el gestor de plugins fisher
curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher

# Instala plugins adicionales
fisher install jorgebucaran/fisher
fisher install IlanCosman/tide@v6
EOF

# Avisa de la existencia de mis apps en AppImage
echo "No olvides instalar Osu! desde AppImage"
