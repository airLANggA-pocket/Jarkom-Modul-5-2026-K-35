#!/bin/sh
apt install -y wget
iptables-save > /root/casper-soal11.rules
wget -O /root/break_fw.sh "https://drive.usercontent.google.com/download?id=1Yb5kX1NKafOGDTbAE7WMYHZkQgpWLTvZ&export=download&confirm=t"
file /root/break_fw.sh
