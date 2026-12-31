#!/usr/bin/env bash
#author:rangapv@yahoo.com
#30-12-2026

copy_command() {

file1="/usr/local/nagios/etc/nrpe/common.cfg"
line0="command\["
line1="command[check_users]=/usr/local/nagios/libexec/check_users -w 5 -c 10"
line2="command[check_load]=/usr/local/nagios/libexec/check_load -w 15,10,5 -c 30,25,20"
line3="command[check_hda1]=/usr/local/nagios/libexec/check_disk -w 20% -c 10% -p /dev/hda1"
line4="command[check_zombie_procs]=/usr/local/nagios/libexec/check_procs -w 5 -c 10 -s Z"
line5="command[check_total_procs]=/usr/local/nagios/libexec/check_procs -w 150 -c 200"

added1=`sudo sed -i.bkp -e "0,/$line0/{/$line0/{" -e "a $line1" -e "a $line2" -e "a $line3" -e "a $line4" -e "a $line5" -e "}}" "$file1"`
added2=`sudo sed -i.bak 's/\r$//' $file1` 

}

copy_command

