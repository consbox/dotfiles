#!/bin/bash

pkg=("hypridle" "hyprland" "hyprlauncher" "hyprlock" "hyprshot" "hyprshutdown"
     "hyprpicker" "hyprpaper" "hyprpolkitagent" "playerctl" "fnott" "waybar"
     "mpd" "mpc" "zathura" "zathura-djvu" "zathura-pdf-poppler" "bash-completion"
     "git" "tmux" "htop" "tree" "7zip" "unzip" "gvfs" "pcmanfm-qt" "breeze5"
     "papirus-icon-theme" "qt5ct" "qt6ct" "noto-fonts" "noto-fonts-cjk"
     "noto-fonts-emoji" "otf-font-awesome" "ttf-dejavu" "ttf-liberation"
     "ttf-nerd-fonts-symbols" "pavucontrol" "firefox" "keepassxc"
     "emacs-wayland" "opencode" "steam" "base-devel" "clang" "cmake"
     "nasm" "sbcl" "raylib")

sudo pacman -S --needed "${pkg[@]}"

systemctl --user enable mpd.service
