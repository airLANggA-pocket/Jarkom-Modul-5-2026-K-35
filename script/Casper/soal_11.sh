#!/bin/sh
ip link set eth0 up
ip addr replace 10.81.4.58/29 dev eth0
ip route replace default via 10.81.4.57
echo "nameserver 8.8.8.8" > /etc/resolv.conf

if ! command -v iptables >/dev/null || ! command -v nc >/dev/null; then
  apt update && apt install -y iptables netcat-traditional
fi

iptables -P INPUT ACCEPT
iptables -F
iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A INPUT -p tcp --dport 5000 -j ACCEPT
iptables -P INPUT DROP
iptables -S

# listener TCP 5000 di latar belakang
nohup sh -c 'while true; do nc -l -p 5000; done' >/dev/null 2>&1 &
