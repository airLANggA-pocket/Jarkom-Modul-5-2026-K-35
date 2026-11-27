#!/bin/sh
iptables -t nat -F
iptables -t mangle -F
iptables -P OUTPUT ACCEPT
iptables-restore < /root/casper-soal11.rules
ip route replace default via 10.81.4.57
iptables -S
