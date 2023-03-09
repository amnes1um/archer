#!/usr/bin/bash

. ./user-agent.sh
. ./apis.sh
. ./components.sh
. ./proxy.sh
. ./net.sh
. ./colors.sh

check_curl
check_wget

function help() {
	echo -e "${White}Welcome to ${On_Red}Archer - spammer tool.${Color_Off}"
	echo -e "${White}${On_Red}Archer${Color_Off}${White} - opensource spam tool."
	echo -e "${White}${URed}Don't use it for bad deeds!${Color_Off}"
	echo ""
	echo -e "${White}Usage: ./archer.sh -[option] <value>"
	echo ""
	echo -e "       Options: -h - Display this text again."
	echo -e "                -p - Enter target phone number."
	echo ""
}

function banner() {
	echo -e "${Green}░█████╗░██████╗░░█████╗░██╗░░██╗███████╗██████╗░"
	echo -e "██╔══██╗██╔══██╗██╔══██╗██║░░██║██╔════╝██╔══██╗"
	echo -e "███████║██████╔╝██║░░╚═╝███████║█████╗░░██████╔╝"
	echo -e "██╔══██║██╔══██╗██║░░██╗██╔══██║██╔══╝░░██╔══██╗"
	echo -e "██║░░██║██║░░██║╚█████╔╝██║░░██║███████╗██║░░██║"
	echo -e "╚═╝░░╚═╝╚═╝░░╚═╝░╚════╝░╚═╝░░╚═╝╚══════╝╚═╝░░╚═╝"
	echo -e "+----------------------------------------------+"
	echo -e "   ${BRed} Open source phone spam tool ${Green}                 "
	echo -e "                                 v0.1           "
	echo -e "+----------------------------------------------+"
	echo ""
}
while getopts ":hp:" option ; do
	case $option in
		h) help
		exit;;
		p) phonenumber=$OPTARG;;
	esac
done

if [[ $internet_state -eq 0 ]] ; then
	rm -rf 1
	banner
	echo -n -e "${White}${On_Green}User: ${White}${On_Red}" ; whoami
	echo -e "${White}${On_Green}Your IP:${White}${On_Red} $ip${Color_Off}"
	echo -e "${Green}+----------------------------------------------+"
	echo -e "${White}${On_Green}Target phone number: ${White}${On_Red}$phonenumber${Color_Off}"
	echo -e "${Red}Attacking...${Color_Off}"
	echo -e "${Red}Ctrl+C to stop${Color_Off}"
	echo -e "${Green}+----------------------------------------------+${Color_off}"

	for ((;;)) ; do
		youla
		yandexeda
	done
else
	echo -e "${Red}Network error!"
	exit 1
fi
