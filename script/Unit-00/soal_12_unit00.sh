#!/bin/sh
ip link set eth0 up
ip addr replace 10.81.4.68/29 dev eth0
ip route replace default via 10.81.4.65
echo "nameserver 8.8.8.8" > /etc/resolv.conf
apt update && apt install -y netcat-traditional
