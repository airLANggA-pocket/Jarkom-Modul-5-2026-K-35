#!/bin/sh
ip link set eth0 up
ip addr replace 10.81.3.195/27 dev eth0
ip route replace default via 10.81.3.193
echo "nameserver 8.8.8.8" > /etc/resolv.conf

if ! command -v iptables >/dev/null || ! command -v nc >/dev/null; then
  apt update && apt install -y iptables netcat-traditional
fi

bash /root/penpen.sh
iptables -S

# listener TCP 80 di latar belakang
nohup sh -c 'while true; do echo "Welcome to $(hostname)" | nc -l -p 80 -q1; done' >/dev/null 2>&1 &
