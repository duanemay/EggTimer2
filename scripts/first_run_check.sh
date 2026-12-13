# -----------------------------------------
# EggTimer 2 for Alfred
# by Carl Smith (@CarlosNZ)
# Updated for Alfred 6 by Duane May (@duanemay)
# -----------------------------------------

#Load standard constants
source ./scripts/includes.sh

#First run check. Also runs again if macOS has cleared the cache folder.
ver=$(cat "$EGGPREFS/version" 2>/dev/null)
if [ "${ver:-0}" -lt 210 ] || [ ! -d "$EGGWD/last_completed_alarm" ]; then
	/bin/bash ./scripts/first_install.sh
fi
