#!/usr/bin/env bash
##author:rangapv@yahoo.com
##29-12-2026
#
nagios_restart() {
ngre1=`sudo /usr/local/nagios/bin/nagios -v /usr/local/nagios/etc/nagios.cfg`
ngre1s="$?"

if [[ ( "$ngre1s" == "0" ) ]]
then
	echo "No Nagios Validation errors Found you can restart Nagios to make new changes work"
        ngre2=`sudo systemctl restart nagios.service`
        ngre2s="$?"
else
	echo "ERROR FOUND: $ngre1"
fi

if [[ ( "$ngre2s" == "0" ) ]]
then
	echo "SUCCESSFULLY Restarted Nagios services"
else
	echo "Nagiosrestart FAILED: $ngre2"
fi

}

nagios_restart
