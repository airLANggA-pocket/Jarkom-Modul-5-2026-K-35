#!/bin/sh
for i in 0 1 2 3 4; do ip link set eth$i up; done
ip addr replace 10.81.4.118/30 dev eth0
ip addr replace 10.81.4.133/30 dev eth1
ip addr replace 10.81.4.109/30 dev eth2
ip addr replace 10.81.4.137/30 dev eth3
ip addr replace 10.81.3.1/25 dev eth4
sysctl -w net.ipv4.ip_forward=1
ip -br a
