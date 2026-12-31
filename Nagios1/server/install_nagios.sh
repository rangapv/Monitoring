#!/usr/bin/env bash
#author:rangapv@yahoo.com
#29-12-2026

install_server() {

flv="apt-get"

preins1=`sudo apt update`
preins2=`sudo $flv -y install policycoreutils selinux-basics selinux-utils selinux-policy-default auditd`
preins3=`sudo $flv -y install autoconf gcc libc6 make wget unzip apache2 php net-tools libapache2-mod-php libgd-dev ufw`
preins4=`sudo $flv -y install openssl libssl-dev`

if [[ ( ! -f ./nagioscore.tar.gz ) ]]
then
ngdwn=`wget -O nagioscore.tar.gz $(wget -q -O - https://api.github.com/repos/NagiosEnterprises/nagioscore/releases/latest  | grep '"browser_download_url":' | grep -o 'https://[^"]*')`
fi

poins1=`tar xzf ./nagioscore.tar.gz`

cd ./nagios-4*/

poins2=`sudo ./configure --with-httpd-conf=/etc/apache2/sites-enabled`
poins3=`sudo make all`

poins4=`sudo make install-groups-users`
poins5=`sudo usermod -a -G nagios www-data`

poins6=`sudo make install`
poins7=`sudo make install-daemoninit`
poins8=`sudo make install-commandmode`
poins9=`sudo make install-config`
poins91=`sudo make install-webconf`
poins92=`sudo a2enmod rewrite`
poins93=`sudo a2enmod cgi`

poins94=`sudo ufw allow Apache`
poins95=`sudo ufw reload`

poins96=`sudo htpasswd -c /usr/local/nagios/etc/htpasswd.users nagiosadmin`

poins97=`sudo systemctl restart apache2.service`
poins98=`sudo systemctl start nagios.service`

poins99=`cd -`

}


install_pluggins() {

plug1=`sudo $flv install -y autoconf gcc libc6 libmcrypt-dev make libssl-dev wget bc gawk dc build-essential snmp libnet-snmp-perl gettext iputils-ping`

if [[ ( ! -f ./nagios-plugins.tar.gz ) ]]
then
plug2=`wget -O nagios-plugins.tar.gz $(wget -q -O - https://api.github.com/repos/nagios-plugins/nagios-plugins/releases/latest  | grep '"browser_download_url":' | grep -o 'https://[^"]*')`
fi

plug3=`tar xzf ./nagios-plugins.tar.gz`
cd ./nagios-plugins-*
plug4=`sudo ./configure`
plug5=`sudo make`
plug6=`sudo make install`
cd -

}

install_nrpe_serveronly() {

if [[ ( ! -f ./nrpe-4*.tar.gz.* ) ]]
then
plug2=`wget https://github.com/NagiosEnterprises/nrpe/archive/nrpe-4.1.0.tar.gz`
fi

plug3=`tar xzf ./nrpe-4*.tar.gz`

cd ~/monit/Nagios1/server/nrpe-nrpe-4*
plug4=`sudo ./configure`
#plug5=`sudo make`
#sudo make install
plug6=`sudo make install-plugin` 
plug7=`sudo make nrpe`
cd -

}


kosuru() {

cd ~/monit/Nagios1/server
ks1=`sudo cp ./commands.cfg /usr/local/nagios/etc/objects`
ks2=`sudo mkdir /usr/local/nagios/etc/objects/servers/`
ks3=`sudo cp ./vetrisoft.cfg ./mylinuxclient1.cfg /usr/local/nagios/etc/objects/servers/`
cd -
}

install_server

install_pluggins

install_nrpe_serveronly

kosuru

