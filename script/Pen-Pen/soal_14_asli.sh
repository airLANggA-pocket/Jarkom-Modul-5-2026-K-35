#!/bin/sh
sed -i "s/^PILOT_START=.*/PILOT_START=01:00/; s/^PILOT_STOP=.*/PILOT_STOP=09:00/; s/^PILOT_DAYS=.*/PILOT_DAYS=Mon,Tue,Wed,Thu,Fri/; s/^STAF_START=.*/STAF_START=10:00/; s/^STAF_STOP=.*/STAF_STOP=16:00/" /root/penpen.sh
head -8 /root/penpen.sh
bash /root/penpen.sh
