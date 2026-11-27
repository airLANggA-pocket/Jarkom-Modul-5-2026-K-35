#!/bin/sh

iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -p icmp -j ACCEPT

# Simpan rules
iptables-save > /root/quarters.rules

# Cek rules
iptables -S
iptables -t nat -S
ip route

# Hapus semua rules pada tabel filter dan NAT
iptables -F
iptables -t nat -F

# Hapus default route yang ditambahkan
ip route del default via 10.81.0.1 dev eth0

# Periksa hasil penghapusan
iptables -S
iptables -t nat -S
ip route

cat <<'EOF' > /root/quarters20.sh
#!/bin/sh

# Restore iptables
iptables-restore < /root/quarters.rules

# Restore routing
ip route replace default via 10.81.0.1 dev eth0
EOF

chmod +x /root/quarters20.sh
./quarters20.sh

iptables -S
iptables -t nat -S
ip route
ping -c 4 10.81.0.1