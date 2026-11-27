#!/bin/sh
ip link set eth0 up
ip addr replace 10.81.3.130/26 dev eth0
ip route replace default via 10.81.3.129
ip -br a
