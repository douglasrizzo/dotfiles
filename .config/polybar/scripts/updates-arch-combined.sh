#!/bin/zsh

# Handle click events
if [[ "$1" == "cli" ]]; then
	alacritty -e "yay"
fi

if ! updates_arch=$(pacman -Qu 2>/dev/null | wc -l); then
	updates_arch=0
fi
if ! updates_aur=$(yay -Qum 2>/dev/null | wc -l); then
	updates_aur=0
fi

if (($updates_arch > 0 && $updates_aur > 0)); then
	echo " ${updates_arch}P${updates_aur}Y"
elif ((updates_arch > 0)); then
	echo " ${updates_arch}P"
elif ((updates_aur > 0)); then
	echo " ${updates_aur}Y"
fi
