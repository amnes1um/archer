#!/usr/bin/bash
#proxy.sh

proxy=$(curl --silent --fail --no-progress-meter --retry 1 https://gimmeproxy.com/api/getProxy?curl=true&protocol=http&supportsHttps=true)
