#!/bin/sh

# Blokir semua trafik yang berasal dari Armisael
iptables -C FORWARD -s 10.81.4.82 -j DROP 2>/dev/null || \
iptables -I FORWARD 1 -s 10.81.4.82 -j DROP

# Blokir semua trafik yang menuju Armisael
iptables -C FORWARD -d 10.81.4.82 -j DROP 2>/dev/null || \
iptables -I FORWARD 1 -d 10.81.4.82 -j DROP

# Tampilkan rules
iptables -vnL FORWARD --line-numbers

# Simpan rules
iptables-save > /root/shigeru.rules