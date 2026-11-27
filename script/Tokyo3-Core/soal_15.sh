#!/bin/sh
ip link set eth0 up
ip addr replace 10.81.4.106/30 dev eth0
ip route replace default via 10.81.4.105
echo "nameserver 8.8.8.8" > /etc/resolv.conf

if ! command -v iptables >/dev/null; then
  apt update && apt install -y iptables
fi

iptables -F INPUT
iptables -A INPUT -p icmp --icmp-type echo-request -m limit --limit 5/second --limit-burst 5 -j ACCEPT
iptables -A INPUT -p icmp --icmp-type echo-request -j DROP
iptables -Z INPUT
iptables -S
