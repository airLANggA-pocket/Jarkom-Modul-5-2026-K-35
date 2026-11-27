#!/bin/sh

# Restore iptables
iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -p icmp -j ACCEPT

iptables-save > /root/archive-vault.rules

# Cek rules
iptables -S
iptables -t nat -S
ip route

# Hapus Rules
iptables -F
iptables -t nat -F

# Hapus default route
ip route del default via 10.81.4.97 dev eth0

# Periksa hasil
iptables -S
iptables -t nat -S
ip route

# Pemulihan Rules
cat <<'EOF' > /root/archive-vault20.sh
#!/bin/sh

# Restore iptables
iptables-restore < /root/archive-vault.rules

# Restore routing
ip route replace default via 10.81.4.97 dev eth0
EOF

chmod +x /root/archive-vault20.sh
./archive-vault20.sh

# Cek hasil
iptables -S
iptables -t nat -S
ip route

ping -c 4 10.81.4.97