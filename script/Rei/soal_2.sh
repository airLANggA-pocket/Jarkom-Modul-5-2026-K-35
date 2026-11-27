#!/bin/sh
for i in 0 1; do ip link set eth$i up; done
ip addr replace 10.81.4.110/30 dev eth0
ip addr replace 10.81.0.1/23 dev eth1
sysctl -w net.ipv4.ip_forward=1
ip -br a
