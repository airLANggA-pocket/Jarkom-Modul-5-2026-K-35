#!/bin/sh
for i in 0 1 2 3 4 5 6 7 8; do ip link set eth$i up; done
dhclient eth0
ip addr replace 10.81.4.105/30 dev eth1
ip addr replace 10.81.4.113/30 dev eth2
ip addr replace 10.81.4.117/30 dev eth3
ip addr replace 10.81.4.165/30 dev eth4
ip addr replace 10.81.4.169/30 dev eth5
ip addr replace 10.81.4.149/30 dev eth6
ip addr replace 10.81.4.157/30 dev eth7
ip addr replace 10.81.4.145/30 dev eth8
sysctl -w net.ipv4.ip_forward=1
ip -br a
