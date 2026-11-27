#!/bin/sh
date -u
sed -i "s/^PILOT_START=.*/PILOT_START=$(date -u -d '-1 hour' +%H:%M)/" /root/penpen.sh
sed -i "s/^PILOT_STOP=.*/PILOT_STOP=$(date -u -d '+1 hour' +%H:%M)/" /root/penpen.sh
sed -i "s/^PILOT_DAYS=.*/PILOT_DAYS=$(date -u +%a)/" /root/penpen.sh
sed -i "s/^STAF_START=.*/STAF_START=$(date -u -d '-1 hour' +%H:%M)/" /root/penpen.sh
sed -i "s/^STAF_STOP=.*/STAF_STOP=$(date -u -d '+1 hour' +%H:%M)/" /root/penpen.sh
head -8 /root/penpen.sh
bash /root/penpen.sh
