#!/usr/bin/env bash
##author:rangapv@yahoo.com
#29-12-2026
#usage: nagiosclient-ip.sh <new-nagios-client-ip> <nagios-client-nameofFile>

echo "This is Nagios Client IP config change to be updated on the Nagios Server"
nagios_client_ip_update() {

if [[ -z "$1" && -z "$2" ]]
then
	echo "The script needs the new Nagios client-IP:"
        echo "script usuage usage: nagiosclient-ip.sh <new-nagios-client-ip> <nagios-client-nameofFile>"
	exit
fi
file1="/usr/local/nagios/etc/nagios.cfg"
file2="/usr/local/nagios/etc/objects/servers/${2}.cfg"
xline1="address"
xline2="address                         ${1}"
xline31="log_file="
chaxinet=`sudo sed -i.bkp. "s/${xline1}.*/${xline2}/" $file2`
chaxinets="$?"
echo "$chaxinets"

if [[ ("$chaxinets" == "0" ) ]]
then
	echo "The file $file2 is changed to reflect the new Nagios-client IP $1"
	grpchk1=`grep -e $file2 $file1`
	grpchk1s="$?"
	if [[ ( "$grpchk1s" == 0 ) ]]
	then
		echo "the client configration file entry is present in the Main nagios.cfg File..all good so far"
	else
		echo "the client configuration file entry is missing in the Main nagios.cfg file, updating its ENTRY now" 
		xline4="cfg_file=${file2}"
                chaxinet2=`sudo sed -E -i.bkp "/${xline31}/a ${xline4}" $file1`
                chaxinets2="$?"
	fi
	echo "Do you need to validate config and restart nagios services.. (y/n)?"
	read input
	if [[ ( "$input" == "y" ) ]]
	then
	source <(curl -s  https://raw.githubusercontent.com/rangapv/Monitoring/refs/heads/main/Nagios1/nagios-restart.sh)
	echo ""
	fi
else
	echo "The Nagios client-IP update failed"
fi

}

nagios_client_ip_update $1 $2
