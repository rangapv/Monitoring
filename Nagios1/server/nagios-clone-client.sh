#!/usr/bin/env bash
#author:rangapv@yahoo.com
#29-12-2026
#THis is run formt eh Nagios server to take an Template of the client config ang cloen it for another newly added client
#input: template name from which to clone.

clone_from_template() {
echo "Enter th name of the client cofig file you would like to call"
read clo2
echo""
echo "Enter the IP of the new box that you want to add for monitoring"
read clo2IP

clo1="/usr/local/nagios/etc/objects/servers/mylinuxclient1.cfg"
clo11="mylinuxclient1"
path1="/usr/local/nagios/etc/objects/servers"
if [[ (-f "$clo1") ]]
then
	client1clo=`sudo cp $clo1 ${path1}/${clo2}.cfg`
        file2="/usr/local/nagios/etc/objects/servers/${clo2}.cfg"

        xline1="address"
        xline2="address                         ${clo2IP}"
	xline3="(\s.*)name(\s.*)mylinux-box"

        chaxinet=`sudo sed -i.bkp. "s/${xline1}.*/${xline2}/" $file2`
        chaxinets="$?"

        chaxinetall=`sudo sed -i.bkp. "s/${clo11}/${clo2}/g" $file2`
	chaxinetalls="$?"

	chaxinetname=`sudo sed -E -i.bkp. "0,/${xline3}/ s/${xline3}/#&/" $file2`
	chaxinetnames="$?"

        echo "$chaxinets"
	if  [[ ( "$chaxinets" == "0" ) ]]
	then
		echo "Successfully set the new client config file with the supplied IP"
	fi
	file1="/usr/local/nagios/etc/nagios.cfg"
	xline3="#Client Configurations"
	xline31="log_file="
	xline4="cfg_file=${file2}"
	chaxinet2=`sudo sed -i.bkp "/${xline31}/a ${xline4}" $file1`
	chaxinets2="$?"
	echo "$chaxinets2"
       
	if [[ ( "$chaxinets" == "0" ) && ( "$chaxinetalls" == "0" ) && ("$chaxinetnames" == "0") && ("$chaxinets2" == "0") ]]
	then
	echo "Do you need to validate config and restart nagios services.. (y/n)?"
        read input
        if [[ ( "$input" == [yY] ) ]]
        then
        source <(curl -s  https://raw.githubusercontent.com/rangapv/Monitoring/refs/heads/main/Nagios1/nagios-restart.sh)
        echo ""
        fi
	fi


fi

}


clone_from_template
