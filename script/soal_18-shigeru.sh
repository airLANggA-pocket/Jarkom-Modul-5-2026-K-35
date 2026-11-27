#!/bin/bash

# Aktifkan IP forwarding
iptables -vnL FORWARD --line-numbers
iptables -t nat -vnL
sysctl net.ipv4.ip_forward

# 1. Izinkan paket balasan koneksi
iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# 2. Izinkan ping dari subnet Casper menuju zona melalui eth1
iptables -A FORWARD -i eth0 -o eth1 -s 10.81.4.56/29 -p icmp --icmp-type echo-request -j ACCEPT

# 3. Izinkan ping dari subnet Casper menuju zona melalui eth2
iptables -A FORWARD -i eth0 -o eth2 -s 10.81.4.56/29 -p icmp --icmp-type echo-request -j ACCEPT

# 4. Blokir trafik lain dari arah Gendou menuju zona melalui eth1
iptables -A FORWARD -i eth0 -o eth1 -j DROP

# 5. Blokir trafik lain dari arah Gendou menuju zona melalui eth2
iptables -A FORWARD -i eth0 -o eth2 -j DROP

iptables -vnL FORWARD --line-numbers

# Simpan rules
iptables-save > /root/shigeru.rules