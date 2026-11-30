# Jarkom-Modul-4-2026-K-35

----
| Nama | NRP |
| ---------------------- | ---------- |
| Dea Chrisna Butarbutar | 5027251035 |
| Pradipta Airlangga Ramadhan | 5027251118 |
----

# IP Address Host : 10.4.89.247

# IP Prefix : 10.81.x.x

# Operation Geofront

# Soal 6
Alamat para pilot: jaringan sudah hidup, tapi para pilot dan staf tidak tahu alamat mereka sendiri. Unit-01 bahkan tidak tahu siapa gateway-nya. Beri IP statis dan gateway ke semua node non-router, sesuai aturan alamat di glosarium. Simpan agar bertahan setelah restart. Tunjukkan ip -br dan ping ke gateway di Unit-01.

Di sini, kita melakukan konfigurasi untuk IP statis dan gateway dari masing-masing node non-router, yaitu: 
- Quarters (A1)

```
auto eth0
iface eth0 inet static
        address 10.81.0.2
        netmask 255.255.254.0
        gateway 10.81.0.1
```

- Comm-Net (A2)

```
auto eth0
iface eth0 inet static
        address 10.81.2.2
        netmask 255.255.255.0
        gateway 10.81.2.1
```

- Hangar-Crew (A3)

```
auto eth0
iface eth0 inet static
        address 10.81.3.2
        netmask 255.255.255.128
        gateway 10.81.3.1
```

- Sachiel (A4)

```
auto eth0
iface eth0 inet static
        address 10.81.3.130
        netmask 255.255.255.192
        gateway 10.81.3.129
```

- Pen-Pen (A5)

```
auto eth0
iface eth0 inet static
        address 10.81.3.194
        netmask 255.255.255.224
        gateway 10.81.3.193
```

- Medic-Bay (A5)

```
auto eth0
iface eth0 inet static
        address 10.81.3.195
        netmask 255.255.255.224
        gateway 10.81.3.193
```

- Relay Node (A6)

```
auto eth0
iface eth0 inet static
        address 10.81.3.226
        netmask 255.255.255.224
        gateway 10.81.3.225
```

- Garden Staff (A7)

```
auto eth0
iface eth0 inet static
        address 10.81.4.2
        netmask 255.255.255.224
        gateway 10.81.4.1
```

- Dock-Crew (A8)

```
auto eth0
iface eth0 inet static
        address 10.81.4.34
        netmask 255.255.255.240
        gateway 10.81.4.33
```

- Entry-Plug (A9)

```
auto eth0
iface eth0 inet static
        address 10.81.4.50
        netmask 255.255.255.248
        gateway 10.81.4.49
```

- Dummy-Plug (A9)

```
auto eth0
iface eth0 inet static
        address 10.81.4.51
        netmask 255.255.255.248
        gateway 10.81.4.49
```

- Magi-Casper (A10)

```
auto eth0
iface eth0 inet static
        address 10.81.4.58
        netmask 255.255.255.248
        gateway 10.81.4.57
```

- Magi-Balthasar (A10)

```
auto eth0
iface eth0 inet static
        address 10.81.4.59
        netmask 255.255.255.248
        gateway 10.81.4.57
```

- Magi-Melchlor (A10)

```
auto eth0
iface eth0 inet static
        address 10.81.4.60
        netmask 255.255.255.248
        gateway 10.81.4.57
```

- Unit-00 (A11)

```
auto eth0
iface eth0 inet static
        address 10.81.4.66
        netmask 255.255.255.248
        gateway 10.81.4.65
```

- Unit-01 (A11)

```
auto eth0
iface eth0 inet static
        address 10.81.4.67
        netmask 255.255.255.248
        gateway 10.81.4.65
```

- Unit-02 (A11)

```
auto eth0
iface eth0 inet static
        address 10.81.4.68
        netmask 255.255.255.248
        gateway 10.81.4.65
```

- Adam (A12)

```
auto eth0
iface eth0 inet static
        address 10.81.4.74
        netmask 255.255.255.248
        gateway 10.81.4.73
```

- Lilith (A12)

```
auto eth0
iface eth0 inet static
        address 10.81.4.75
        netmask 255.255.255.248
        gateway 10.81.4.73
```

- Armisael (A13)

```
auto eth0
iface eth0 inet static
        address 10.81.4.82
        netmask 255.255.255.248
        gateway 10.81.4.81
```

- Zeruel (A13)

```
auto eth0
iface eth0 inet static
        address 10.81.4.83
        netmask 255.255.255.248
        gateway 10.81.4.81
```

- Radar-Array (A14)

```
auto eth0
iface eth0 inet static
        address 10.81.4.90
        netmask 255.255.255.248
        gateway 10.81.4.89
```

- Archive-Vault (A15)

```
auto eth0
iface eth0 inet static
        address 10.81.4.98
        netmask 255.255.255.252
        gateway 10.81.4.97
```

- Spy (A16)

```
auto eth0
iface eth0 inet static
        address 10.81.4.102
        netmask 255.255.255.252
        gateway 10.81.4.101
```

- Tokyo3-Core (A17)

```
auto eth0
iface eth0 inet static
        address 10.81.4.106
        netmask 255.255.255.252
        gateway 10.81.4.105
```
Gateway adalah alamat pertama yang bisa dipakai di subnet tersebut, yaitu interface router yang menghadap subnet itu. Konfigurasi ditulis di `/etc/network/interfaces` agar tetap ada setelah restart. 

Untuk uji `ip -br a` dan ping ke gateway milih Unit-01 adalah sebagai berikut.

![bukti-6](/images/soal_6-bukti-dari-unit-01.png)

# Soal 7
Membangunkan MAGI: Casper, Balthasar, dan Melchior di Switch-Terminal menunggu diaktifkan. Ritsuko ingin ketiganya melayani dulu, urusan keamanan dibahas nanti. Pasang iptables dan netcat-traditional lewat /root/<nama>.sh, lalu nyalakan listener sesuai port di glosarium. Dari Lilith, kirim pesan ke ketiganya dan ke port 5001 Balthasar. Tampilkan pesan yang diterima di tiap node.

Pertama, kita harus memastikan jaringan ke internet menyala dengan:
```
echo "nameserver 8.8.8.8" > /etc/resolv.conf
```

Kemudian, kita install netcat-traditional sebelum melanjutkan penggunaannya pada masing-masing node pada Magi-Casper, Magi-Balthasar, dan Magi-Melchior. Untuk menyalakan listener, dengan port 5000 untuk Magi-Casper, maka kita memasang iptables dengan port 5000.

```
cat <<'EOF' > /root/magi-casper.sh
# Firewall
iptables -C INPUT -p tcp --dport 5000 -j ACCEPT 2>/dev/null ||
iptables -I INPUT -p tcp --dport 5000 -j ACCEPT

# Listener port 5000
while true; do
    nc.traditional -l -p 5000
done
EOF
```

Pada Magi-Balthasar, dengan port 5000 dan 5001:

```
cat <<'EOF' > /root/magi-balthasar.sh
#!/bin/sh

# DNS
echo "nameserver 8.8.8.8" > /etc/resolv.conf

# Install packages
apt update
apt install -y iptables netcat-traditional

# Firewall Port 5000
iptables -C INPUT -p tcp --dport 5000 -j ACCEPT 2>/dev/null ||
iptables -I INPUT -p tcp --dport 5000 -j ACCEPT

# Firewall Port 5001
iptables -C INPUT -p tcp --dport 5001 -j ACCEPT 2>/dev/null ||
iptables -I INPUT -p tcp --dport 5001 -j ACCEPT

# Listener Port 5000
while true; do
    nc.traditional -l -p 5000
done &

# Listener Port 5001
while true; do
    nc.traditional -l -p 5001
done &

wait
EOF
```
Pada Magi-Melchior, dengan port 5000:

```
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
```
Rule iptables ACCEPT pada chain INPUT mengizinkan koneksi masuk ke port tersebut. Loop while true menjaga listener tetap hidup setelah satu koneksi selesai. 

Kemudian, kita mengirim pesan dari Lilith menuju port yang sudah dipasang di node-node tersebut.

- Lilith ke Magi-Casper port 5000

![](/images/soal_7-lilith-ke-casper.png)

- Lilith ke Magi-Balthasar 5000 dan 5001

![](/images/soal_7-lilith-ke-balthasar.png)

- Lilith ke Magi-Melchior port 5000

![](/images/soal_7-lilith-ke-melchior.png)

# Soal 8
Mengenali kondisi normal: Pen-Pen dan Tokyo3-Core sudah ditandai sebagai calon sasaran pertama SEELE. Sebelum dilindungi, keduanya harus melayani dulu agar kamu tahu kondisi normalnya. Koneksi ke port 80 dijawab Welcome to {hostname}. Koneksi ke port 8080 di Tokyo3-Core dijawab syifa imutz. Tunjukkan nc dari Lilith ke ketiga port itu. Tunjukkan juga bahwa port yang tidak dilayani, misalnya 22, langsung gagal, bukan menggantung. 

Untuk koneksi ke port 80 dan 8080 untuk Tokyo3-Core dan port 80 untuk Pen-Pen dengan menambahkan pesan, maka kita melakukan perintah berikut.

Pada Tokyo3-Core:
```
# Listener TCP Port 80
printf 'Welcome to Tokyo3-Core\n' | nc.traditional -l -p 80

# Listener TCP Port 8080
printf 'syifa imutz\n' | nc.traditional -l -p 8080
```
![](/images/soal_8-welcome-to-tokyo3-core.png)
![](/images/soal_8-pesan.png)

Pada Pen-Pen:
```
printf 'Welcome to Pen-Pen\n' | nc.traditional -l -p 80
```
![](/images/soal_8-welcome-to-pen-pen.png)

Sementara itu, untuk port yang dilayani akan langsung gagal karena tidak ada proses yang listen dan tidak ada firewall yang menahan.

![](/images/soal_8-port22.png)

# Soal 9
Jalur belakang diutak-atik: tengah malam masuk laporan bahwa ada yang mengutak-atik jalur belakang di sekitar Shigeru. Lilith tidak mendapat jawaban dari Armisael, padahal Armisael masih bisa ping gateway-nya sendiri. Jalankan break_routing.sh di Shigeru. Buktikan Lilith bisa ping Armisael kembali setelah perbaikan.

![](/images/soal_9-lilith-gagal-ping-1.png)
![](/images/soal_9-armisael.png)

```
sysctl -w net.ipv4.ip_forward=1

# Hapus blackhole route
ip route del blackhole 10.81.4.72/29 2>/dev/null

# Hapus policy rule priority 90
ip rule del priority 90 2>/dev/null

# Bersihkan routing table 100
ip route flush table 100

# Pulihkan default route
ip route replace default via 10.81.4.157 dev eth0

ip route

ip rule show
```
![](/images/soal_9-lilith-setelah-perbaikan-1.png)

# Soal 10
Para pilot terkunci di dalam: paginya giliran para pilot mengeluh. Unit-01, Unit-02, dan Unit-00 di Cage tidak bisa ping 8.8.8.8. Padahal Spy di Intel baik-baik saja, dan ping dari Cage ke Lilith normal. Jalankan break_nat.sh di Misato dan di Gendo. Filenya sama, dijalankan di masing-masing node. Jelaskan kenapa Cage terdampak tapi Intel tidak. Buktikan Unit-01 bisa ping 8.8.8.8, dan sebutkan di router mana alamat sumber diterjemahkan.

![](/images/soal_10-spy-ping.png)
![](/images/soal_10-unit-01-gagal-ping.png)

![](/images/soal_10-script-dirusak-di-misato.png)
![](/images/soal_10-script-rusak-di-gendo.png)

Untuk melihat dampak dari script yang sudah dirusak tersebut, maka dijalankan command berikut pada kedua node:
```
iptables -t nat -vnL POSTROUTING 
ip route
ip route get 8.8.8.8
```
![](/images/soal_10-ip-route.png)

Gangguan akses internet pada Unit-01, Unit-02, dan Unit-00 terjadi karena aturan NAT pada jalur Cage mengalami kerusakan. Cage sendiri menggunakan jalur melalui Misato, sedangkan Intel menggunakan jalur berbeda sehingga Spy tidak ikut terkena. Pada Gendo, terdapat aturan RETURN yang mengecualikan jaringan Cage dari proses MASQUERADE. Kemudian, untuk translasi alamat sumber jaringan Cage dilakukan oleh Misato menggunakan SNAT dengan alamat translasi 172.31.99.1.

# Soal 16
Pencuri yang mencoba setiap pintu: dari Switch-Lab, Dummy-Plug mengetuk port sensitif Tokyo3-Core satu per satu seperti pencuri. Ritsuko ingin tahu setiap percobaannya, dan pintunya harus dibanting. Setiap koneksi TCP dari Dummy-Plug ke port 22, 23, dan 3306 di Tokyo3-Core harus dicatat di log dengan prefix huruf besar SCAN-NERV:, lalu ditolak seketika. Port 80 dan 8080 tetap bisa diakses, dan klien lain tidak boleh terganggu. Buktikan nc -w dari Dummy-Plug ke port 22, 23, dan 3306 langsung ditolak, dan ke port 80 dan 8080 berhasil. Tunjukkan counter rule pencatatan, karena log kernel sering tidak terlihat di container.

Untuk melakukan koneksi TCP dari node Dummy-Plug ke port 22, 23, dan 3306, maka kita menambahkan iptables dengan multiport pada Tokyo3-Core. Kita juga menambahkan awalan SCAN-NERV untuk setiap log nya dengan menggunakan `--log-prefix`. 
```
iptables -I INPUT 1 -s 10.81.4.51 -p tcp -m multiport --dports 22,23,3306 -j LOG --log-prefix "SCAN-NERV: " --log-level 4

iptables -I INPUT 2 -s 10.81.4.51 -p tcp -m multiport --dports 22,23,3306 -j REJECT --reject-with tcp-reset
```

Kemudian, untuk mengecek rules yang sudah kita terapkan, kita mengeceknya dengan menjalankan ini:
```
iptables -L -n -v --line-numbers
```
![](/images/soal_16-tokyo3-core.png)

Setelah selesai, kita melihat pencatatan dengan menggunakan netcat pada Dummy-Plug pada ketiga port yang tadi.
Koneksi ke port 22, 23, dan 3306 harus ditolak: 
```
nc -zv -w 3 10.81.4.106 22
nc -zv -w 3 10.81.4.106 23
nc -zv -w 3 10.81.4.106 3306
```
Kemudian, koneksi ke port 80 dan 8080 harus berhasil:
```
nc -zv -w 3 10.81.4.106 80
nc -zv -w 3 10.81.4.106 8080
```
Bukti ditolak dan berhasil:
![](/images/soal_16-dummy-plug.png)

# Soal 17 
Sihir hitam di jalur paket: Ritsuko meninggalkan memo di meja Gendo. Paket dari Casper ke Zeruel tidak pernah sampai ke Zeruel, karena ada router yang diam-diam mengalihkannya ke tempat lain. "Cari saja router yang menjadi gateway Switch-Terminal." Gendo menyuruhmu meniru router yang diam-diam itu untuk menjebak siapa pun. Di Fuyutsuki, alihkan setiap koneksi TCP dari Magi-Casper ke Zeruel supaya sampai di Pen-Pen. Casper tidak boleh sadar. Balasan yang ia terima harus tetap terlihat datang dari Zeruel. Ping tidak dialihkan. Nyalakan listener port 9000 di Pen-Pen dan Zeruel. Dari Casper, kirim pesan ke IP Zeruel port 9000. Buktikan pesan itu muncul di Pen-Pen, bukan di Zeruel. Tunjukkan juga tabel conntrack di Fuyutsuki.

Pertama, kita menghapus rules yang sebelumnya agar tidak bertabrakan:
```
iptables -t nat -D PREROUTING -i eth3 -s 10.81.4.58 -d 10.81.4.83 -p tcp -j DNAT --to-destination 10.81.3.194 2>/dev/null

iptables -t nat -D POSTROUTING -o eth2 -s 10.81.4.58 -d 10.81.3.194 -p tcp -j SNAT --to-source 10.81.4.125 2>/dev/null
```

Setelah itu, kita mengalihkan koneksi TCP dari Casper ke Zeruel menjadi ke Pen-Pen:
```
iptables -t nat -A PREROUTING \
-i eth3 -s 10.81.4.58 -d 10.81.4.83 \
-p tcp -j DNAT --to-destination 10.81.3.194
```

Kemudian, balasan yang datang nanti harus melewati Fuyutsuki.
```
iptables -t nat -A POSTROUTING \
-o eth2 -s 10.81.4.58 -d 10.81.3.194 \
-p tcp -j SNAT --to-source 10.81.4.125
```
Sebelum menjalankannya, kita menyalakan port 9000 dahulu dari Pen-Pen dan Zeruel:
```
nc -lvkp 9000
```
Setelah menyala, kita lanjutkan mencoba mengirim pesan dari Magi-Casper ke Zeruel dengan port 9000.
```
echo "Halo dari Magi-Casper" | nc -v -w 3 10.81.4.83 9000
```
![](/images/soal_17-casper-ke-pen-pen.png)

Kemudian, kita menjalankan tabel conntrack:
```
iptables -t nat -L -n -v --line-numbers
conntrack -L -p tcp
cat /proc/net/nf_conntrack
```
![](/images/soal_17-conntrack-fuyutsuki.png)

# Soal 18
Gerbang Monolith dan Radar: Monolith dan Radar menyimpan rahasia terbesar NERV, dan Shigeru menjaganya tanpa kompromi. Pasang aturan di Shigeru. Node di dalam zona boleh memulai koneksi ke mana saja, dan balasannya tetap sampai. Node di luar zona tidak boleh memulai koneksi ke dalam zona. Satu pengecualian: ping dari subnet Terminal boleh masuk. Tolak berdasarkan arah datangnya, yaitu semua yang datang dari sisi Shigeru yang menghadap Gendo. Jangan menulis subnet luar satu per satu, supaya subnet baru langsung ikut terblokir. Buktikan ping Casper ke Zeruel berhasil, sedangkan ping Lilith ke Zeruel gagal.

Pertama, kita melakukan IP forwarding:
```
iptables -vnL FORWARD --line-numbers
iptables -t nat -vnL
sysctl net.ipv4.ip_forward
```
Kemudian, untuk mengizinkan balasan koneksi dengan menggunakan ACCEPT:
```
iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
```
Untuk mengizinkan koneksi dari Magi-Casper melalui eth1:
```
iptables -A FORWARD -i eth0 -o eth1 -s 10.81.4.56/29 -p icmp --icmp-type echo-request -j ACCEPT
```

Untuk mengizinkan koneksi dari Magi-Casper melalui eth2:
```
iptables -A FORWARD -i eth0 -o eth2 -s 10.81.4.56/29 -p icmp --icmp-type echo-request -j ACCEPT
```

Untuk memblokir trafik lain dari daerah Gendo yang melalui eth1:
```
iptables -A FORWARD -i eth0 -o eth1 -j DROP
```

Untuk memblokir trafik lain dari daerah Gendo yang melalui eth2:
```
iptables -A FORWARD -i eth0 -o eth2 -j DROP

iptables -vnL FORWARD --line-numbers
```
Simpan rules:
```
iptables-save > /root/shigeru.rules
```
Kita melakukan pengecekan dengan melakukan ping dari Casper dan Lilith:

Ping dari Magi-Casper berhasil ke Zeruel
```
ping -c 4 10.81.4.83
```
![](/images/soal_18-berhasil-zeruel.png)

Ping dari Lilith gagal ke Zeruel
```
ping -c 4 10.81.4.83
```
![](/images/soal_18-lilith-gagal-ke-zeruel.png)

![](/images/soal_18-traceroute.png)

# Soal 19
Hukuman untuk sang pengkhianat: hitung mundur tinggal beberapa menit. Armisael tidak boleh lagi bicara dengan siapa pun, tapi Zeruel di sebelahnya tidak boleh ikut terhukum. Blokir semua lalu lintas masuk dan keluar Armisael, termasuk ke gateway dan tetangga satu switch. Isolasi tidak boleh dikerjakan di dalam Armisael, karena pengkhianat tidak bisa dipercaya. Untuk uji nc, nyalakan listener TCP 9000 di Armisael, Zeruel, dan Lilith. Ke Seele pakai TCP 53. Buktikan ping dan nc dari Armisael ke Seele, Zeruel, dan Lilith gagal. Buktikan ping dan nc dari Zeruel ke Seele dan Lilith berhasil.

Pertama, kita memblokir lalu lintas dari Armisael tanpa mengubahnya di Armisael sendiri. Caranya adalah dengan melalui Shigeru yang merupakan router yang terhubung ke node Armisael. 
```
# Blokir yang dari Armisael
iptables -C FORWARD -s 10.81.4.82 -j DROP 2>/dev/null || \
iptables -I FORWARD 1 -s 10.81.4.82 -j DROP

# Blokir menuju Armisael
iptables -C FORWARD -d 10.81.4.82 -j DROP 2>/dev/null || \
iptables -I FORWARD 1 -d 10.81.4.82 -j DROP
```
```
# Menampilkan rules
iptables -vnL FORWARD --line-numbers
```

```
# Simpan rules
iptables-save > /root/shigeru.rules
```
Dengan demikian, akses masuk dan keluar sudah terblokir.

Yang tersisa adalah koneksi dari gateway ke tetangga satu switchnya. Caranya adalah dengan memutus kabel dari Switch ke Armisael atau mengganti port yang terhubung pada interface Switch tersebut.

Kemudian, kita melakukan pengecekan koneksi masuk dan keluar yang sudah diterapkan sebelumnya.

![](/images/soal_19-zeruel-seele.png)
![](/images/soal_19-armisael-port-9000.png)
![](/images/soal_19-armisael-zeruel-gagal.png)
![](/images/soal_19-lilith-port-9000.png)
![](/images/soal_19-zeruel-lilith.png)
![](/images/soal_19-armisal-lilith-gagal.png)
![](/images/soal_19-zeruel-port-9000.png)

# Soal 20
Uji kebakaran Geofront: NERV harus bisa dibangun ulang dengan cepat. Pilih tiga node sendiri, minimal satu router. Di tiap node, simpan dulu rule dengan iptables-save ke /root/<nama>.rules. Lalu hapus semua rule iptables termasuk tabel nat, dan hapus rute yang kamu tambahkan sendiri. Pulihkan rule dengan iptables-restore, dan pulihkan rute dengan /root/<nama>.sh. Lakukan pemulihan itu dua kali berturut-turut. Hasilnya harus sama: rule dan rute tidak dobel, dan node berfungsi seperti semula. Buktikan jumlah baris iptables -S dan iptables -t nat -S sama setelah pemulihan pertama dan kedua. Buktikan juga node itu berfungsi lagi.

Di sini, yang dilakukan pertama adalah menyimpan rules yang sudah diterapkan sebelumnya. Karena di sini, rules yang diterapkan belum ada, maka kita membuat contoh rules sebagai berikut.

Rules yang diterapkan adalah sebagai berikut.
```
iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -p icmp -j ACCEPT

Setelah menerapkan rules tadi, kita lakukan penyimpanan dengan `iptables-save`.
```
iptables-save > /root/archive-vault.rules
```

![](/images/soal_20-archive-vault-save.png)

Untuk mengecek rules:
```
iptables -S
iptables -t nat -S
ip route
```

Kemudian, kita menghapus rules beserta default routenya.
```
iptables -F
iptables -t nat -F
ip route del default via 10.81.4.97 dev eth0
```

![](/images/soal_20-archive-vault-delete.png)

Untuk mengecek rules setelah menghapusnya:
```
iptables -S
iptables -t nat -S
ip route
```

Setelah itu, kita lakukan pemulihan terhadap rules yang sudah dihapus.
```
iptables-restore < /root/archive-vault.rules
ip route replace default via 10.81.4.97 dev eth0
EOF
```

![](/images/soal_20-archive-vault-restore.png)

Untuk pengecekan apakah sudah berjalan kembali dan cek koneksi.
```
ping -c 4 10.81.4.97
```

Command yang sama dijalankan pada misato dan quarters:

- Pada Misato
![](/images/soal_20-misato-save.png)
![](/images/soal_20-misato-delete.png)
![](/images/soal_20-misato-restore.png)

Untuk cek koneksi, kita melakukan ping:
```
ping -c 4 10.81.4.149
```

![](/images/soal_20-misato-koneksi.png)

- Pada Quarters
![](/images/soal_20-quarters-save.png)
![](/images/soal_20-quarters-delete.png)
![](/images/soal_20-quarters-restore.png)

Untuk cek koneksi:
```
ping -c 4 10.81.0.1
```

![](/images/soal_20-quarters-koneksi.png)