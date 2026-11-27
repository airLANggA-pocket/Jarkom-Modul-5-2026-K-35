#!/bin/sh
for i in 0 1 2 3; do ip link set eth$i up; done
ip addr replace 10.81.4.166/30 dev eth0
ip addr replace 10.81.4.121/30 dev eth1
ip addr replace 10.81.4.141/30 dev eth2
ip addr replace 10.81.4.97/30 dev eth3
sysctl -w net.ipv4.ip_forward=1
ip -br a
