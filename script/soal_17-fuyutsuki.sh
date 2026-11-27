#!/bin/bash

# Aktifkan IP forwarding
sysctl -w net.ipv4.ip_forward=1

# Hapus aturan lama agar tidak duplikat
iptables -t nat -D PREROUTING -i eth3 -s 10.81.4.58 -d 10.81.4.83 -p tcp -j DNAT --to-destination 10.81.3.194 2>/dev/null

iptables -t nat -D POSTROUTING -o eth2 -s 10.81.4.58 -d 10.81.3.194 -p tcp -j SNAT --to-source 10.81.4.125 2>/dev/null

# Alihkan TCP Casper -> Zeruel ke Pen-Pen
iptables -t nat -A PREROUTING \
-i eth3 -s 10.81.4.58 -d 10.81.4.83 \
-p tcp -j DNAT --to-destination 10.81.3.194

# Pastikan balasan melewati Fuyutsuki
iptables -t nat -A POSTROUTING \
-o eth2 -s 10.81.4.58 -d 10.81.3.194 \
-p tcp -j SNAT --to-source 10.81.4.125