#!/usr/bin/env bash
##author:rangapv@yahoo.com
#29-12-2026
#usage: nagiosclient.sh <new-nagios-server-ip>

echo "This is server-ip changes to be updated on the Nagios Client Box"
nagios_client_restart() {

if [[ (-z "$1" ) ]]
then
	echo "The script needs the new Nagios Server-IP:"
        echo "script usuage {nagiosclient.sh <new-nagios-server-ip>}"
	exit
fi
echo "$1"
bkpnrpecf=`cp /etc/xinetd.d/nrpe ./nrpe.bkp`
file2="/etc/xinetd.d/nrpe"
xline1="only_from       = 127.0.0.1"
xline2="    only_from       = 127.0.0.1 ${1}"
chaxinet=`sudo sed -i[bkp] "s/.*${xline1}.*/${xline2}/" $file2`
chaxinets="$?"

if [[ ("$chaxinets" == "0" ) ]]
then
	echo "THe file nrpe(config) in etc/xinetd.d folder is changed to reflect the new Nagios-server IP $1"
	nrpere1=`sudo service xinetd restart`
	nrpere1s="$?"
	if [[ ( "$nrpere1s" == "0" ) ]]
	then
		echo "nrpe deamon on the CLient is restared successfully"
	else
		echo "nrpe deamon restart FAILED"
	fi
else
	echo "The Nagios Server-IP update failed"
fi

}

nagios_client_restart $1
