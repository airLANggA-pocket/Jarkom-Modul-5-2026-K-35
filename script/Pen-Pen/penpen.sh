#!/bin/bash
# Jadwal dalam UTC (WIB = UTC+7)
PILOT_START=01:00
PILOT_STOP=09:00
PILOT_DAYS=Mon,Tue,Wed,Thu,Fri
STAF_START=10:00
STAF_STOP=16:00

PILOT=10.81.4.66,10.81.4.67,10.81.4.68,10.81.3.130
STAF=10.81.4.74,10.81.4.75
DUMMY=10.81.4.50,10.81.4.51,10.81.4.102

iptables -F INPUT

# Terduga Dummy System: selalu ditolak
iptables -A INPUT -s $DUMMY -p icmp --icmp-type echo-request -j DROP
iptables -A INPUT -s $DUMMY -p tcp --dport 80 -j DROP

# Pilot: hanya dalam jam pilot, Senin-Jumat
iptables -A INPUT -s $PILOT -p icmp --icmp-type echo-request -m time --timestart $PILOT_START --timestop $PILOT_STOP --weekdays $PILOT_DAYS -j ACCEPT
iptables -A INPUT -s $PILOT -p tcp --dport 80 -m time --timestart $PILOT_START --timestop $PILOT_STOP --weekdays $PILOT_DAYS -j ACCEPT
iptables -A INPUT -s $PILOT -p icmp --icmp-type echo-request -j DROP
iptables -A INPUT -s $PILOT -p tcp --dport 80 -j DROP

# Staf: hanya dalam jam staf, setiap hari
iptables -A INPUT -s $STAF -p icmp --icmp-type echo-request -m time --timestart $STAF_START --timestop $STAF_STOP -j ACCEPT
iptables -A INPUT -s $STAF -p tcp --dport 80 -m time --timestart $STAF_START --timestop $STAF_STOP -j ACCEPT
iptables -A INPUT -s $STAF -p icmp --icmp-type echo-request -j DROP
iptables -A INPUT -s $STAF -p tcp --dport 80 -j DROP
