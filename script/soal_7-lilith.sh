#!/bin/sh

# Jika sudah menyalakan port
echo "Pesan Lilith ke Casper" | nc.traditional -w 3 10.81.4.58 5000
echo "Pesan Lilith ke Balthasar" | nc.traditional -w 3 10.81.4.59 5000
echo "Pesan Lilith ke Balthasar" | nc.traditional -w 3 10.81.4.59 5001
echo "Pesan Lilith ke Melchior" | nc.traditional -w 3 10.81.4.60 5000
