#!/bin/sh

cat <<'EOF' > /root/pen-pen.sh
#!/bin/sh
# DNS
echo "nameserver 8.8.8.8" > /etc/resolv.conf

# Listener TCP Port 80
while true; do
    printf 'Welcome to Pen-Pen\n' | nc.traditional -l -p 80
done
EOF