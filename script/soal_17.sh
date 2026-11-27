#!/bin.sh

# Nyalain port 9000 di Pen-Pen
nc -lvkp 9000

# Nyalain port 9000 di Zeruel
nc -lvkp 9000

# Dari Magi-Casper untuk ke Zeruel
echo "Halo dari Magi-Casper" | nc -v -w 3 10.81.4.83 9000

# Tabel conntrack
iptables -t nat -L -n -v --line-numbers
conntrack -L -p tcp
cat /proc/net/nf_conntrack

# Dari Magi-Casper untuk mengirim ke Pen-Pen
ping -c 4 10.81.4.83