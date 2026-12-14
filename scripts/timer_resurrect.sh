# -----------------------------------------
# EggTimer 2 for Alfred
# by Carl Smith (@CarlosNZ)
# Updated for Alfred 6 by Duane May (@duanemay)
# -----------------------------------------

#Load standard constants
source ./scripts/includes.sh

#Notification Function
source ./scripts/notify_functions.sh

deadtimer="$1"

OLD_IFS=$IFS
IFS=$'\n'

#Get info for dead timer
timer_lines=($(cat "$deadtimer"))
item="${timer_lines[1]}"
epochdue="${timer_lines[2]}"
duetime="${timer_lines[3]}"
mins="${timer_lines[4]}"
type="${timer_lines[5]}"
alarm_repeat="${timer_lines[6]}"


##Normal Timers
if [ $type = normal ]; then
	#Is it overdue?
	if [ $epochdue -lt $(date +%s) ]; then
		#growlnotify "Better late than never. Timer \"$item\" was due at $duetime. Sorry." -s
		notify "Timer Completed" "EggTimer" "Better late than never." "Timer \"$item\" was due at $duetime. Sorry." "timer"
		rm -f "$EGGWD"/last_completed_timer/*
		cp $deadtimer "$EGGWD"/recent_timers
		mv $deadtimer "$EGGWD"/last_completed_timer
		exit
	else  #Restart it
		/bin/bash ./scripts/timer.sh "$epochdue $mins $item"  > /dev/null 2>&1 &
		#growlnotify "Timer resurrected:"$'\n'"\"$item\""$'\n'"Due at $duetime." -s
	fi
exit
fi

##Auto Timers
if [ $type = auto ]; then
	#Is it overdue?
	if [ $epochdue -lt $(date +%s) ]; then
		#When's it next due?
		secs=$((mins*60))
		while [ $epochdue -lt $(date +%s) ]
		do
			epochdue=$((epochdue+secs))
		done
	fi
	#Restart it
	duetime=$(date -j -f %s $epochdue +%I:%M%p)	#New duetime
	/bin/bash ./scripts/timer_auto.sh "$epochdue $mins $item"  > /dev/null 2>&1 &
	#growlnotify "Auto-timer resurrected:"$'\n'"\"$item\""$'\n'"Next due at $duetime." -s
exit
fi

##Alarms
#Standard alarms
if [ $type = alarm ] && [ -z $alarm_repeat ]; then
	#Is it overdue?
	if [ $epochdue -lt $(date +%s) ]; then
		#growlnotify "Better late than never. Alarm \"$item\" was due at $duetime. Sorry." -s
		notify "Alarm Completed" "EggTimer" "Better late than never." "Alarm \"$item\" was due at $duetime. Sorry." "alarm"
		rm -f "$EGGWD"/last_completed_alarm/*
		cp $deadtimer "$EGGWD"/recent_timers
		mv $deadtimer "$EGGWD"/last_completed_alarm
		exit
	else	#Restart it
		/bin/bash ./scripts/timer_alarm.sh "$epochdue $duetime $item"  > /dev/null 2>&1 &
		#growlnotify "Alarm resurrected:"$'\n'"\"$item\""$'\n'"Due at $duetime." -s
	fi
	exit
fi

#Repeating Alarms
if [ $type = alarm ] && [ $alarm_repeat ]; then
	#Is it overdue?
	if [ $epochdue -lt $(date +%s) ]; then
		#When's it next due
		if [ $alarm_repeat = hourly ]; then
			secs=3600
		else	#must be daily
			secs=86400
		fi
		while [ $epochdue -lt $(date +%s) ]
		do
			epochdue=$((epochdue+secs))
		done
	fi
	#Restart it
	duetime=$(date -j -f %s $epochdue +%I:%M%p)	#New duetime
	/bin/bash ./scripts/timer_alarm.sh "$epochdue $duetime $item $alarm_repeat"  > /dev/null 2>&1 &
	#growlnotify "Alarm resurrected:"$'\n'"\"$item\""$'\n'"Next due at $duetime." -s
	exit
fi

IFS=$OLD_IFS
exit
