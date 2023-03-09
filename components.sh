#!/usr/bin/bash
#components.sh

#curl
function check_curl() {
	if command -v curl /dev/null/ 2&>1 ; then
		clear
	else
		apt update && apt upgrade -y
		apt install curl
		clear
	fi
}
#wget
function check_wget() {
	if command -v wget /dev/null 2&>1 ; then
		clear
	else
		apt update && apt upgrade -y
		apt install wget
		clear
	fi
}
#gsort
function check_gsort() {
	if command -v gsort /dev/null 2&>1 ; then
		clear
	else
		apt update && apt upgrade -y
		apt install gsort
		clear
	fi
}
