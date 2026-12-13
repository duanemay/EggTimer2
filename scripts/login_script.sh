# -----------------------------------------
# EggTimer 2 for Alfred
# by Carl Smith (@CarlosNZ)
# Updated for Alfred 6 by Duane May (@duanemay)
# -----------------------------------------

#Load standard constants
source ./scripts/includes.sh

#Remove pesky hidden .DS_Store files (Is there a better way to avoid this problem?)
rm -f "$EGGWD"/running_timers/.DS_Store
rm -f "$EGGWD"/running_autotimers/.DS_Store
rm -f "$EGGWD"/running_alarms/.DS_Store

#script_dir=$(dirname "$0")

OLD_IFS=$IFS
IFS=$'\n'

sleep 30	#Pause to give enough time for other system processes to launch.
	 
#Check for stopped timers
for timer in "$EGGWD"/running_timers/*
	do
		[ -e "$timer" ] || continue
		timer_lines=( $(cat "$timer") )
		#Check if timer's bash processID still exists, and resurrect if not.
		timer_status=$(ps -o command= -p ${timer_lines[0]} | grep -o 'scripts/timer')
		if [ ! $timer_status ]; then
			/bin/bash ./scripts/timer_resurrect.sh "$timer" &
		fi				
	done


#Check for stopped auto-timers
for autotimer in "$EGGWD"/running_autotimers/*
	do
		[ -e "$autotimer" ] || continue
		autotimer_lines=( $(cat "$autotimer") )
		#Check if timer's bash processID still exists, and resurrect if not.
		timer_status=$(ps -o command= -p ${autotimer_lines[0]} | grep -o 'scripts/timer')
		if [ ! $timer_status ]; then
			/bin/bash ./scripts/timer_resurrect.sh "$autotimer"	&
		fi
	done

#Check for stopped alarms
for alarm in "$EGGWD"/running_alarms/*
	do
		[ -e "$alarm" ] || continue
		alarm_lines=( $(cat "$alarm") )
		#Check if timer's bash processID still exists, and resurrect if not.
		timer_status=$(ps -o command= -p ${alarm_lines[0]} | grep -o 'scripts/timer')
		if [ ! $timer_status ]; then
			/bin/bash ./scripts/timer_resurrect.sh "$alarm" &
		fi
	done
IFS=$OLD_IFS

exit
