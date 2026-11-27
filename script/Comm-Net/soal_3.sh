#!/bin/sh
ip link set eth0 up
ip addr replace 10.81.2.2/24 dev eth0
ip route replace default via 10.81.2.1
ip -br a
