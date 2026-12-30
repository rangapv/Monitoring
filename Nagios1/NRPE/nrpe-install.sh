#!/usr/bin/env bash
##author:rangapv@yahoo.com
#28-12-2026
#

install_nrpe_on_client() {
prenrpe1=`sudo apt install net-tools`
prenrpe2=``
if [[ (! -f ./linux-nrpe-agent.tar.gz) ]]
then
    nrpe1=`wget http://assets.nagios.com/downloads/nagiosxi/agents/linux-nrpe-agent.tar.gz`
fi
nrpe2=`tar xzf linux-nrpe-agent.tar.gz`
nrpe3=`cd linux-nrpe-agent;sudo ./fullinstall`

}

install_nrpe_on_server() {
prenrpe1=`sudo apt install net-tools`
prenrpe2=``
nrpe1=`wget http://assets.nagios.com/downloads/nagiosxi/agents/linux-nrpe-agent.tar.gz`
nrpe2=`tar xzf linux-nrpe-agent.tar.gz`
cd linux-nrpe-agent
nrpe3=`sudo ./configure;make check_nrpe;make install-plugin`

}

check_nrpe() {
chk_nrpe1=`netstat -at | grep nrpe`
chk_nrpe1s="$?"

chk_nrpe2=`/usr/local/nagios/libexec/check_nrpe -H localhost`
chk_nrpe2s="$?"

chk_nrpe3=`systemctl status nagios-nrpe-server`
chk_nrpe3s="$?"

chk_nrpe4=`ls /etc/xinetd.d/ | grep -i nrpe`
chk_nrpe4s="$?"

if [[ ( "$chk_nrpe1s" == "0") ]]
then
	echo "NRPE is successfully installed"
	echo "$chk_nrpe1" 
	echo ""
	echo "$chk_nrpe2"
	if [[ ( "$chk_nrpe3s" == "0" ) ]]
	then
		echo "In this system NRPE is installed as a systemctl service"
	fi
	if [[ ( "$chk_nrpe4s" == "0" ) ]]
	then
		echo "In this system NRPE is installed as xinetd.d service"
		echo "If you need to change the Monitoring servers IP change this file /etc/xinetd.d/nrpe "
		echo "If you need to eestart nrpe then sudo systemctl restart xinetd"
	fi
else
	echo "NRPE is not isntalled"
fi

}

install_nrpe_on_client

#install_nrpe_on_server

check_nrpe
