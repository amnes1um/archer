#!/usr/bin/bash
#apis.sh

#youla
function youla() {
	curl --silent --fail -X POST https://youla.ru/web-api/auth/request_code \
		--data-urlencode phone="$phonenumber" \

	if [[ $? -eq 0 ]] ; then
		echo -e "${White}${On_Green}Service:${Color_Off}${White}${On_Red}Youla${Color_Off} ${Green}|${Color_Off} ${White}Status:${Color_Off} ${Green}Sended.${Color_Off}"
	else
		echo -e "${White}${On_Green}Service:${Color_Off}${White}${On_Red}Youla${Color_Off} ${Green}|${Color_Off} ${White}Status:${Color_Off} ${Red}Error!${Color_Off}"
	fi
}
#yandex eda
function yandexeda() {
	curl --silent --fail -X POST https://eda.yandex/api/v1/user/request_authentication_code \
                --data-urlencode phone="$phonenumber" \

        if [[ $? -eq 0 ]] ; then
                echo -e "${White}${On_Green}Service:${Color_Off}${White}${On_Red}Yandex Eda${Color_Off} ${Green}|${Color_Off} ${White}Status:${Color_Off} ${Green}Sended.${Color_Off}"
        else
                echo -e "${White}${On_Green}Service:${Color_Off}${White}${On_Red}Yandex Eda${Color_Off} ${Green}|${Color_Off} ${White}Status:${Color_Off} ${Red}Error!${Color_Off}"
        fi

}

