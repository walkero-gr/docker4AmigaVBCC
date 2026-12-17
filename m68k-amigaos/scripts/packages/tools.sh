#!/usr/bin/bash
#
set -e

# Install pi-coding-agent. REMOVE before release, this is only for my local dev environment
echo -e "${CCPINK}${CCBOLD}\n---> Install pi-coding-agent and rtk ${CCEND}";
	npm install -g --ignore-scripts @earendil-works/pi-coding-agent
	curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/master/install.sh | sh && \
		mv /root/.local/bin/rtk /usr/bin/ && \
		rm -rf /root/.local


echo -e "${CCPINK}${CCBOLD}\n---> Install redmine-cli ${CCEND}";
  curl -fsSL https://raw.githubusercontent.com/aarondpn/redmine-cli/main/install.sh | bash && \
		mv /root/.local/bin/redmine /usr/bin/ && \
		rm -rf /root/.local
