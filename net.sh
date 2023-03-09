#!/usr/bin/bash
#net.sh

internet_state=$(wget -q --spider https://duckduckgo.com)
ip=$(curl -s eth0.me)
