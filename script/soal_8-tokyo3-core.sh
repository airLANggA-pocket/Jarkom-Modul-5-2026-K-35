#!/bin/sh
echo "nameserver 8.8.8.8" > /etc/resolv.conf

cat <<'EOF' > /root/tokyo3-core.sh
#!/bin/sh

# DNS
echo "nameserver 8.8.8.8" > /etc/resolv.conf

# Listener TCP Port 80
while true; do
    printf 'Welcome to Tokyo3-Core\n' | nc.traditional -l -p 80
done &

# Listener TCP Port 8080
while true; do
    printf 'syifa imutz\n' | nc.traditional -l -p 8080
done &

wait
EOF
