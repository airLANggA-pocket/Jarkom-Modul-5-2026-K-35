#!/bin/sh
for n in 10.81.2.0/24 10.81.3.224/27 10.81.4.128/30; do ip route replace $n via 10.81.4.114; done
for n in 10.81.0.0/23 10.81.3.0/25 10.81.4.0/27 10.81.4.32/28 10.81.4.108/30 10.81.4.132/30 10.81.4.136/30; do ip route replace $n via 10.81.4.118; done
for n in 10.81.3.128/26 10.81.4.48/29 10.81.4.96/30 10.81.4.120/30 10.81.4.140/30; do ip route replace $n via 10.81.4.166; done
ip route replace 10.81.4.100/30 via 10.81.4.170
ip route replace 10.81.4.64/29 via 10.81.4.150
for n in 10.81.4.80/28 10.81.4.160/30; do ip route replace $n via 10.81.4.158; done
for n in 10.81.3.192/27 10.81.4.56/29 10.81.4.72/29 10.81.4.124/30 10.81.4.152/30; do ip route replace $n via 10.81.4.146; done
ip route
