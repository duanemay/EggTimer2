# -----------------------------------------
# EggTimer 2 for Alfred
# by Carl Smith (@CarlosNZ)
# Updated for Alfred 6 by Duane May (@duanemay)
# -----------------------------------------

#notify NAME TITLE ITEM DETAIL
#Speaks the alert and shows a macOS notification.
notify () {
	osascript - "$1" "$2" "$3" "$4" > /dev/null <<'EOD'
on run argv
	set {alertName, alertTitle, alertItem, alertDetail} to argv
	display notification alertItem & linefeed & alertDetail with title alertName subtitle alertTitle
	say alertTitle & " " & alertDetail
end run
EOD
}
