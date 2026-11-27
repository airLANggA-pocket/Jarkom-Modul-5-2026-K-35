#!/bin/sh
for i in 0 1 2; do ip link set eth$i up; done
ip addr replace 10.81.4.114/30 dev eth0
ip addr replace 10.81.4.129/30 dev eth1
ip addr replace 10.81.2.1/24 dev eth2
sysctl -w net.ipv4.ip_forward=1
ip -br a
