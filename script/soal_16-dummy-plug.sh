#!/bin/sh

# Ditolak
nc -zv -w 3 10.81.4.106 22
nc -zv -w 3 10.81.4.106 23
nc -zv -w 3 10.81.4.106 3306

# Berhasil
nc -zv -w 3 10.81.4.106 80
nc -zv -w 3 10.81.4.106 8080