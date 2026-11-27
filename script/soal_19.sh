#!/bin/bash

# Dari Armisael
nc -l -p 9000

# Dari Zeruel
nc -l -p 9000

# Dari Lilith
nc -l -p 9000

# Uji dari Armisael: Gagal
ping -c 4 8.8.8.8
ping -c 4 10.81.4.83
ping -c 4 10.81.4.75

nc -zv -w 3 8.8.8.8 53
nc -zv -w 3 10.81.4.83 9000
nc -zv -w 3 10.81.4.75 9000

# Uji dari Zeruel: Berhasil
ping -c 4 8.8.8.8
ping -c 4 10.81.4.75

nc -zv -w 3 8.8.8.8 53
nc -zv -w 3 10.81.4.75 9000
nc -zv -w 3 10.81.4.75 9000

# Untuk bukti dari Shigeru
iptables -vnL FORWARD --line-numbers