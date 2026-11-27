#!/bin/sh

iptables -I INPUT 1 -s 10.81.4.51 -p tcp -m multiport --dports 22,23,3306 -j LOG --log-prefix "SCAN-NERV: " --log-level 4

iptables -I INPUT 2 -s 10.81.4.51 -p tcp -m multiport --dports 22,23,3306 -j REJECT --reject-with tcp-reset

# Untuk cek
iptables -L -n -v --line-numbers