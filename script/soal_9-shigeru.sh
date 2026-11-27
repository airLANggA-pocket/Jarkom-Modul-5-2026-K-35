#!/bin/sh

sysctl -w net.ipv4.ip_forward=1

# Hapus blackhole route
ip route del blackhole 10.81.4.72/29 2>/dev/null

# Hapus policy rule priority 90
ip rule del priority 90 2>/dev/null

# Bersihkan routing table 100
ip route flush table 100

# Pulihkan default route
ip route replace default via 10.81.4.157 dev eth0

# Cek hasil konfigurasi
echo "========== IP ROUTE =========="
ip route

echo "========== IP RULE =========="
ip rule show

echo "========== IP FORWARD =========="
sysctl net.ipv4.ip_forward