#!/bin/sh
iptables -t nat -F
iptables -t nat -A POSTROUTING -s 10.81.0.0/16 -o eth0 -j MASQUERADE
iptables -t nat -S
