# -----------------------------------------
# EggTimer 2 for Alfred
# by Carl Smith (@CarlosNZ)
# Updated for Alfred 6 by Duane May (@duanemay)
# -----------------------------------------

#Load standard constants
source ./scripts/includes.sh

agent="$HOME/Library/LaunchAgents/net.philosophicalzombie.eggtimer.plist"

#Ask user for permission to install launchd startup check
permission=$(osascript - "$wfdir/resources/icon.icns" <<'EOD'
on run argv
	activate
	display dialog "Would you like EggTimer to resume your running timers when you log back in to your computer after a restart?

See documentation (“timer help” in Alfred) for more info." buttons {"No thanks", "Do it!"} default button "Do it!" with title "EggTimer for Alfred" with icon POSIX file (item 1 of argv)
end run
EOD
)

if [ "$permission" = "button returned:Do it!" ]; then
	#Create plist for launchd item. It takes effect at the next login.
	mkdir -p "$HOME/Library/LaunchAgents"
	rm -f "$agent"
	plutil -create xml1 "$agent"
	plutil -insert Label -string net.philosophicalzombie.eggtimer "$agent"
	plutil -insert ProgramArguments -json '["/bin/bash","./scripts/login_script.sh"]' "$agent"
	plutil -insert WorkingDirectory -string "$EGGPREFS/login" "$agent"
	plutil -insert RunAtLoad -bool true "$agent"
	#Without this, launchd stops the resumed timers as soon as the login script ends.
	plutil -insert AbandonProcessGroup -bool true "$agent"
fi
