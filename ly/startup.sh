#!/bin/sh
# This file is executed when starting Ly (before the TTY is taken control of)
# Sets the Linux console palette to match the MangoWM / Foot / Fuzzel theme:
# dark green-black background (#10140e), off-white text (#e8f0dc), lime accent (#b6f36b), urgent pink (#ff7a90).
# Ly runs in eight-color mode (full_color = false) and maps TB_BLACK/TB_RED/TB_GREEN/TB_WHITE here.
# Installed as /etc/ly/startup.sh (see README).

if [ "$TERM" = "linux" ]; then
	# Foot's ANSI palette (regular0..7, bright0..7), with black set to the
	# Foot/Mango background and regular7 to the theme foreground so Ly's
	# eight-color output matches #10140e / #e8f0dc / #b6f36b.
	BLACK="10140e"       # bg / regular0 (171d13 in Foot) -> use background
	DARK_RED="ff7a90"    # regular1
	DARK_GREEN="b6f36b"  # regular2 (lime accent)
	DARK_YELLOW="e8d87a" # regular3
	DARK_BLUE="7fc8f8"   # regular4
	DARK_MAGENTA="d8a8ff" # regular5
	DARK_CYAN="72e0c4"   # regular6
	LIGHT_GRAY="e8f0dc"  # regular7 / Ly fg (Foot regular7 is dce6d0) -> use theme text
	DARK_GRAY="6f7f62"   # bright0
	RED="ff9aab"         # bright1
	GREEN="c8ff82"       # bright2
	YELLOW="f4e89b"      # bright3
	BLUE="a3d9ff"        # bright4
	MAGENTA="e8c4ff"     # bright5
	CYAN="9bf0db"        # bright6
	WHITE="ffffff"       # bright7

	COLORS="${BLACK} ${DARK_RED} ${DARK_GREEN} ${DARK_YELLOW} ${DARK_BLUE} ${DARK_MAGENTA} ${DARK_CYAN} ${LIGHT_GRAY} ${DARK_GRAY} ${RED} ${GREEN} ${YELLOW} ${BLUE} ${MAGENTA} ${CYAN} ${WHITE}"

	i=0
	while [ $i -lt 16 ]; do
		printf "\033]P%x%s" ${i} "$(echo "$COLORS" | cut -d ' ' -f$(( i + 1 )))"

		i=$(( i + 1 ))
	done

	clear # for fixing background artifacting after changing colors
fi
