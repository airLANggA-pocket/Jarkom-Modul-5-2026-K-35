#!/bin/sh

echo "nameserver 8.8.8.8" > /etc/resolv.conf
ping -c 4 deb.debian.org
apt update
apt install -y ifupdown iptables netcat-traditional

cat <<'EOF' > /root/magi-melchior.sh
#!/bin/sh

# DNS
echo "nameserver 8.8.8.8" > /etc/resolv.conf

# Firewall Port 5000
iptables -C INPUT -p tcp --dport 5000 -j ACCEPT 2>/dev/null ||
iptables -I INPUT -p tcp --dport 5000 -j ACCEPT

# Listener Port 5000
while true; do
    nc.traditional -l -p 5000
done
EOF
