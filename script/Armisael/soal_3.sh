#!/bin/sh
ip link set eth0 up
ip addr replace 10.81.4.83/29 dev eth0
ip route replace default via 10.81.4.81
ip -br a
