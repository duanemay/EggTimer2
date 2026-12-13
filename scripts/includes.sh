version="2.1"

#Working directories
#Alfred 4 and later keep workflow data in folders without a version number, and pass
#their locations in these variables. The fixed paths are for the login script, which
#runs outside Alfred.
EGGPREFS="${alfred_workflow_data:-$HOME/Library/Application Support/Alfred/Workflow Data/carlosnz.eggtimer2}"
EGGWD="${alfred_workflow_cache:-$HOME/Library/Caches/com.runningwithcrayons.Alfred/Workflow Data/carlosnz.eggtimer2}"

wfdir=$PWD		#Get workflow directory

#Make text safe to put in the XML results that Alfred reads
xml () {
	echo "$1" | sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g' -e 's/>/\&gt;/g' -e 's/"/\&quot;/g'
}
