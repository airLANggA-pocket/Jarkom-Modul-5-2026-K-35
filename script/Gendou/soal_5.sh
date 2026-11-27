#!/bin/sh
iptables -P INPUT ACCEPT
iptables -P FORWARD ACCEPT
iptables -F

iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A INPUT -i eth0 -p udp --sport 67 --dport 68 -j ACCEPT
iptables -A INPUT -s 10.81.0.0/16 ! -i eth0 -j ACCEPT

iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A FORWARD -s 10.81.0.0/16 ! -i eth0 -o eth0 -j ACCEPT
iptables -A FORWARD -s 10.81.0.0/16 -d 10.81.0.0/16 ! -i eth0 -j ACCEPT

iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -S
