#!/usr/bin/env sh
bold=$(tput bold)
normal=$(tput sgr0)

install_stuff() {
	echo "${bold}Installing yay...${normal}"
	sudo pacman -S --needed git base-devel &&
		git clone https://aur.archlinux.org/yay.git &&
		cd yay &&
		makepkg -si &&
		cd .. &&
		rm -rf yay

	echo "${bold}Installing stuff from pacman and AUR...${normal}"
	grep -hvE '^[[:space:]]*(#|$)' \
		packages/aur/common.txt packages/aur/hyprland.txt \
		packages/pacman/common.txt packages/pacman/hyprland.txt |
		yay -S --needed -
}

link_stuff() {
	echo "${bold}Linking home files with stow...${normal}"
	stow . -t $HOME
	echo "${bold}Copying configs into root dirs...${normal}"
	sudo sh root-configs/copy.sh
	echo "${bold}Enabling user services...${normal}"
	systemctl --user enable waybar.service
}

link_private_patterns() {
	echo "${bold}Linking the private pattern list the leak-check hook reads...${normal}"
	local data="${XDG_DATA_HOME:-$HOME/.local/share}"
	if [ -e "$data/private-patterns" ] && [ ! -L "$data/private-patterns" ]; then
		echo "$data/private-patterns is a regular file; move it into the private-patterns repo first"
		return 1
	fi
	[ -d "$data/private-patterns-repo" ] ||
		git clone git@github.com:douglasrizzo/private-patterns.git "$data/private-patterns-repo" ||
		return 1
	ln -sfn private-patterns-repo/private-patterns "$data/private-patterns"
}

download_stuff() {
	echo "${bold}Downloading Zotero addons to ~/Downloads...${normal}"
	wget https://github.com/bwiernik/zotero-shortdoi/releases/latest/download/zotero-shortdoi-1.3.9.xpi -P ~/Downloads
	wget https://github.com/retorquere/zotero-better-bibtex/releases/latest/download/zotero-better-bibtex-5.2.70.xpi -P ~/Downloads
	wget https://github.com/jlegewie/zotfile/releases/latest/download/zotfile-5.0.16-fx.xpi -P ~/Downloads
	wget https://github.com/willsALMANJ/Zutilo/releases/latest/download/zutilo.xpi -P ~/Downloads
	wget https://github.com/retorquere/zotero-storage-scanner/releases/latest/download/zotero-storage-scanner-5.0.8.xpi -P ~/Downloads
}

install_python() {
	curl -fsSL https://pyenv.run | sh &&
		echo 'export PYENV_ROOT="$HOME/.pyenv"' >>${ZDOTDIR:-$HOME}/.zshrc
	curl -LsSf https://astral.sh/uv/install.sh | sh &&
		echo '[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"' >>${ZDOTDIR:-$HOME}/.zshrc &&
		echo 'eval "$(pyenv init - zsh)"' >>${ZDOTDIR:-$HOME}/.zshrc &&
		echo 'eval $(uv generate-shell-completion zsh)' >>${ZDOTDIR:-$HOME}/.zshrc
}
