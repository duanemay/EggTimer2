# -----------------------------------------
# EggTimer 2 for Alfred
# by Carl Smith (@CarlosNZ)
# Updated for Alfred 6 by Duane May (@duanemay)
# -----------------------------------------

#Load standard constants
source ./scripts/includes.sh

##Build Eggtimer working folders in proper location
mkdir -p "$EGGPREFS" "$EGGWD"/{running_timers,running_autotimers,running_alarms,recent_timers,last_completed_timer,last_completed_autotimer,last_completed_alarm}
if [ ! -s "$EGGPREFS/snoozetimer.txt" ]; then
	echo 9 > "$EGGPREFS/snoozetimer.txt"
fi

#Keep a copy of the scripts for the login check, which runs outside Alfred and may not be
#allowed to read the workflow folder (for example when Alfred's settings sync to a cloud drive).
rm -rf "$EGGPREFS/login"
mkdir -p "$EGGPREFS/login"
cp -R scripts sounds "$EGGPREFS/login"

#Ask about resuming timers at login, once. This runs in the background because
#Alfred is waiting for this script before it can show any results.
if [ ! -e "$EGGPREFS/login_asked" ]; then
	touch "$EGGPREFS/login_asked"
	/bin/bash ./scripts/login_ask.sh > /dev/null 2>&1 &
fi

echo 210 > "$EGGPREFS/version"
