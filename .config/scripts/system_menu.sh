#!/bin/bash

yad --fixed \
	--image="dialog-question" \
	--title "Alert" \
	--text "What do you want to do?" \
	--button="Shutdown:0" \
	--button="Reboot:1" \
	--button="Log Out:2"

ret=$?

[[ $ret -eq 0 ]] && systemctl poweroff
[[ $ret -eq 1 ]] && systemctl reboot
[[ $ret -eq 2 ]] && hyprctl dispatch 'hl.dsp.exit()'
