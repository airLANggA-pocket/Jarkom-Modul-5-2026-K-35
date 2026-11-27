#!/bin/sh
ip link set eth0 up
ip addr replace 10.81.4.59/29 dev eth0
ip route replace default via 10.81.4.57
echo "nameserver 8.8.8.8" > /etc/resolv.conf

if ! command -v iptables >/dev/null || ! command -v nc >/dev/null; then
  apt update && apt install -y iptables netcat-traditional
fi

iptables -F INPUT
iptables -A INPUT -p tcp -m multiport --dports 5000,5001 -s 10.81.4.58,10.81.4.66,10.81.4.67,10.81.4.68,10.81.3.130 -j ACCEPT
iptables -A INPUT -p tcp -m multiport --dports 5000,5001 -j REJECT --reject-with tcp-reset
iptables -S

# listener di latar belakang (tidak perlu dua konsol)
nohup sh -c 'while true; do nc -l -p 5000; done' >/dev/null 2>&1 &
nohup sh -c 'while true; do nc -l -p 5001; done' >/dev/null 2>&1 &
