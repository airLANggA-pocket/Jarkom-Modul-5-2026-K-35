# Jarkom-Modul-5-2026-K-35

----
| Nama | NRP |
| ---------------------- | ---------- |
| Dea Chrisna Butarbutar | 5027251035 |
| Pradipta Airlangga Ramadhan | 5027251118 |
----

# IP Address Host : 10.4.89.247

# IP Prefix : 10.81.x.x

# Operation Geofront

## Topologi
![](./images/topologi.png)

## Babak 1: Membangun Geofront

### Soal 1 - VLSM

Markas tanpa peta: tengah malam alarm meraung, dan Ritsuko terdiam. Markas sebesar ini dibangun tanpa peta alamat. Gendo anti pemborosan, jadi tiap subnet memakai prefix terkecil yang muat. Bagi prefix IP kelompokmu dengan VLSM untuk 17 LAN dan 16 link antar-router, urut dari kebutuhan terbesar. Tunjukkan tabel berisi network, prefix, gateway, broadcast, IP terpakai, dan sisa. Tunjukkan juga gambar pohon IP, dengan subnet jalur Dummy-Plug ke Armisael dilingkari. Di laporan, jelaskan hitungan satu subnet.

**Konsep.**

- Tiap LAN memerlukan alamat untuk host dalam container, gateway, network, dan broadcast. Link antar-router memakai `/30` (4 alamat, 2 usable).
- Pilih blok terkecil yang memuat kebutuhan: `2^h` alamat, dengan prefix `/(32-h)`.
- Urutkan berdasarkan kebutuhan terbesar; jika ukuran sama, LAN didahulukan daripada link, lalu ikuti urutan tabel.
- Gateway memakai alamat usable pertama. Alamat node mengikuti tabel VLSM kelompok.

**Langkah.**

1. **Hitung prefix satu subnet.** Switch-Quarters membutuhkan 500 alamat host dalam container dan satu alamat gateway: `500 + 1 = 501` alamat usable. Blok 256 alamat (`/24`) tidak cukup; blok 512 alamat (`/23`) menyediakan 510 alamat usable. Maka network Quarters adalah `10.81.0.0/23`, gateway `10.81.0.1`, broadcast `10.81.1.255`, dan sisa kebutuhan `510 - 501 = 9` alamat usable.

2. **Alokasikan 17 LAN.** Nilai prefix, alamat, dan sisa berikut disalin dari VLSM_k-35.xlsx. Kebutuhan (+GW) mencakup host dalam container dan gateway; kolom IP node menunjukkan alamat container yang dicatat di tabel kelompok.

| No. | LAN | Network/prefix | Gateway | IP node | Broadcast | Usable | Terpakai (host + GW) | Sisa |
|---:|---|---|---|---|---|---:|---:|---:|
| 1 | Switch-Quarters | 10.81.0.0/23 | 10.81.0.1 | Quarters 10.81.0.2 | 10.81.1.255 | 510 | 501 | 9 |
| 2 | Switch-Comm | 10.81.2.0/24 | 10.81.2.1 | Comm-Net 10.81.2.2 | 10.81.2.255 | 254 | 201 | 53 |
| 3 | Switch-Hangar | 10.81.3.0/25 | 10.81.3.1 | Hangar-Crew 10.81.3.2 | 10.81.3.127 | 126 | 101 | 25 |
| 4 | Switch-Bunker | 10.81.3.128/26 | 10.81.3.129 | Sachiel 10.81.3.130 | 10.81.3.191 | 62 | 56 | 6 |
| 5 | Switch-Medic | 10.81.3.192/27 | 10.81.3.193 | Medic-Bay 10.81.3.194; Pen-Pen 10.81.3.195* | 10.81.3.223 | 30 | 27 | 3 |
| 6 | Switch-Relay | 10.81.3.224/27 | 10.81.3.225 | Relay-Node 10.81.3.226 | 10.81.3.255 | 30 | 26 | 4 |
| 7 | Switch-Garden | 10.81.4.0/27 | 10.81.4.1 | Garden-Staff 10.81.4.2 | 10.81.4.31 | 30 | 15 | 15 |
| 8 | Switch-Dock | 10.81.4.32/28 | 10.81.4.33 | Dock-Crew 10.81.4.34 | 10.81.4.47 | 14 | 13 | 1 |
| 9 | Switch-Lab | 10.81.4.48/29 | 10.81.4.49 | Entry-Plug 10.81.4.50; Dummy-Plug 10.81.4.51 | 10.81.4.55 | 6 | 6 | 0 |
| 10 | Switch-Terminal | 10.81.4.56/29 | 10.81.4.57 | Magi-Casper 10.81.4.58; Magi-Balthasar 10.81.4.59; Magi-Melchior 10.81.4.60 | 10.81.4.63 | 6 | 4 | 2 |
| 11 | Switch-Cage | 10.81.4.64/29 | 10.81.4.65 | Unit-01 10.81.4.66; Unit-02 10.81.4.67; Unit-00 10.81.4.68 | 10.81.4.71 | 6 | 4 | 2 |
| 12 | Switch-Dogma | 10.81.4.72/29 | 10.81.4.73 | Lilith 10.81.4.74; Adam 10.81.4.75 | 10.81.4.79 | 6 | 3 | 3 |
| 13 | Switch-Monolith | 10.81.4.80/29 | 10.81.4.81 | Zeruel 10.81.4.82; Armisael 10.81.4.83 | 10.81.4.87 | 6 | 3 | 3 |
| 14 | Switch-Radar | 10.81.4.88/29 | 10.81.4.89 | Radar-Array 10.81.4.90 | 10.81.4.95 | 6 | 5 | 1 |
| 15 | Switch-Archive | 10.81.4.96/30 | 10.81.4.97 | Archive-Vault 10.81.4.98 | 10.81.4.99 | 2 | 2 | 0 |
| 16 | Switch-Intel | 10.81.4.100/30 | 10.81.4.101 | Spy 10.81.4.102 | 10.81.4.103 | 2 | 2 | 0 |
| 17 | Switch-Cmd | 10.81.4.104/30 | 10.81.4.105 | Tokyo3-Core 10.81.4.106 | 10.81.4.107 | 2 | 2 | 0 |

*Spreadsheet menempatkan Medic-Bay di .194 dan Pen-Pen di .195. Tabel host pada soal menulis Pen-Pen lebih dulu; script/soal_6.sh dan bukti Soal 8 memakai Pen-Pen .194, sedangkan script/Pen-Pen/soal_14.sh memakai .195. Sumber-sumber tersebut berbeda dan belum diseragamkan.

3. **Alokasikan 16 link antar-router.** Setiap link memakai /30. IP induk adalah usable pertama dan IP anak usable kedua, sesuai tabel VLSM.

| No. | Link | Network/prefix | IP induk | IP anak | Broadcast |
|---:|---|---|---|---|---|
| 18 | Yui–Rei | 10.81.4.108/30 | Yui 10.81.4.109 | Rei 10.81.4.110 | 10.81.4.111 |
| 19 | Gendou–Hikari | 10.81.4.112/30 | Gendou 10.81.4.113 | Hikari 10.81.4.114 | 10.81.4.115 |
| 20 | Gendou–Yui | 10.81.4.116/30 | Gendou 10.81.4.117 | Yui 10.81.4.118 | 10.81.4.119 |
| 21 | Asuka–Kensuke | 10.81.4.120/30 | Asuka 10.81.4.121 | Kensuke 10.81.4.122 | 10.81.4.123 |
| 22 | Fuyutsuki–Maya | 10.81.4.124/30 | Fuyutsuki 10.81.4.125 | Maya 10.81.4.126 | 10.81.4.127 |
| 23 | Hikari–Kaworu | 10.81.4.128/30 | Hikari 10.81.4.129 | Kaworu 10.81.4.130 | 10.81.4.131 |
| 24 | Yui–Shinji | 10.81.4.132/30 | Yui 10.81.4.133 | Shinji 10.81.4.134 | 10.81.4.135 |
| 25 | Yui–Mari | 10.81.4.136/30 | Yui 10.81.4.137 | Mari 10.81.4.138 | 10.81.4.139 |
| 26 | Asuka–Ritsuko | 10.81.4.140/30 | Asuka 10.81.4.141 | Ritsuko 10.81.4.142 | 10.81.4.143 |
| 27 | Gendou–Fuyutsuki | 10.81.4.144/30 | Gendou 10.81.4.145 | Fuyutsuki 10.81.4.146 | 10.81.4.147 |
| 28 | Gendou–Misato | 10.81.4.148/30 | Gendou 10.81.4.149 | Misato 10.81.4.150 | 10.81.4.151 |
| 29 | Fuyutsuki–Toji | 10.81.4.152/30 | Fuyutsuki 10.81.4.153 | Toji 10.81.4.154 | 10.81.4.155 |
| 30 | Gendou–Shigeru | 10.81.4.156/30 | Gendou 10.81.4.157 | Shigeru 10.81.4.158 | 10.81.4.159 |
| 31 | Shigeru–Makoto | 10.81.4.160/30 | Shigeru 10.81.4.161 | Makoto 10.81.4.162 | 10.81.4.163 |
| 32 | Gendou–Asuka | 10.81.4.164/30 | Gendou 10.81.4.165 | Asuka 10.81.4.166 | 10.81.4.167 |
| 33 | Gendou–Kaji | 10.81.4.168/30 | Gendou 10.81.4.169 | Kaji 10.81.4.170 | 10.81.4.171 |

Total blok yang dialokasikan adalah 1.196 alamat, dari 10.81.0.0 sampai 10.81.4.171.

![Topologi GNS3 dengan lintasan Dummy-Plug ke Armisael yang disorot; kotak merah mencantumkan subnet di sepanjang lintasan](images/topologi%20bulat.png)


### Soal 2 - Geofront Gelap Gulita

Geofront gelap gulita: kabel sudah ditarik, tapi saat Misato menekan tombol daya, Geofront tetap gelap. Tidak ada alamat dan tidak ada rute. Pasang semua node di GNS3 sesuai topologi. Beri IP ke tiap interface router sesuai soal 1, lalu aktifkan IP forwarding di semua router. Hanya Gendo yang terhubung ke NAT1 dan mendapat alamat lewat DHCP. Router lain baru bisa memasang paket setelah soal 4, karena internet baru ada saat itu. Tunjukkan ip -br di tiap router dan ping dua ujung tiap link router ke router.

**Konsep.**

- Tiap interface link memakai blok /30, sedangkan interface LAN router memakai gateway usable pertama.
- IP forwarding diaktifkan pada seluruh router agar paket dapat diteruskan antarinterface.
- Gendou memperoleh alamat sisi luar dari DHCP NAT1.

**Langkah.**

1. **Konfigurasikan interface router.** Skrip sumber ada di script/<Router>/soal_2.sh. Ringkasan berikut mengikuti konfigurasi skrip.

| Router | Interface dan alamat IPv4 |
|---|---|
| Gendou | eth0 DHCP; eth1 10.81.4.105/30; eth2 10.81.4.113/30; eth3 10.81.4.117/30; eth4 10.81.4.165/30; eth5 10.81.4.169/30; eth6 10.81.4.149/30; eth7 10.81.4.157/30; eth8 10.81.4.145/30 |
| Yui | eth0 10.81.4.118/30; eth1 10.81.4.133/30; eth2 10.81.4.109/30; eth3 10.81.4.137/30; eth4 10.81.3.1/25 |
| Hikari | eth0 10.81.4.114/30; eth1 10.81.4.129/30; eth2 10.81.2.1/24 |
| Asuka | eth0 10.81.4.166/30; eth1 10.81.4.121/30; eth2 10.81.4.141/30; eth3 10.81.4.97/30 |
| Fuyutsuki | eth0 10.81.4.146/30; eth1 10.81.4.153/30; eth2 10.81.4.125/30; eth3 10.81.4.57/29 |
| Shigeru | eth0 10.81.4.158/30; eth1 10.81.4.161/30; eth2 10.81.4.81/29 |
| Misato | eth0 10.81.4.150/30; eth1 10.81.4.65/29 |
| Kaji | eth0 10.81.4.170/30; eth1 10.81.4.101/30 |
| Maya | eth0 10.81.4.126/30; eth1 10.81.3.193/27 |
| Toji | eth0 10.81.4.154/30; eth1 10.81.4.73/29 |
| Kaworu | eth0 10.81.4.130/30; eth1 10.81.3.225/27 |
| Shinji | eth0 10.81.4.134/30; eth1 10.81.4.1/27 |
| Rei | eth0 10.81.4.110/30; eth1 10.81.0.1/23 |
| Mari | eth0 10.81.4.138/30; eth1 10.81.4.33/28 |
| Kensuke | eth0 10.81.4.122/30; eth1 10.81.3.129/26 |
| Ritsuko | eth0 10.81.4.142/30; eth1 10.81.4.49/29 |
| Makoto | eth0 10.81.4.162/30; eth1 10.81.4.89/29 |

Periksa interface dan forwarding di setiap router setelah menjalankan skripnya:

```bash
ip -br a
cat /proc/sys/net/ipv4/ip_forward
```

![Alamat interface Gendou](images/Screenshot%202026-11-24%20101106.png)

Catatan: screenshot Gendou memperlihatkan eth0 hanya memiliki alamat link-local dan belum menampilkan alamat IPv4 dari DHCP. Bukti DHCP aktif di eth0 masih perlu dilengkapi.

![Alamat interface Yui](images/Screenshot%202026-11-24%20101409.png)

![Alamat interface Hikari](images/Screenshot%202026-11-24%20101505.png)

![Alamat interface Asuka](images/Screenshot%202026-11-24%20101535.png)

![Alamat interface Fuyutsuki](images/Screenshot%202026-11-24%20101519.png)

![Alamat interface Shigeru](images/Screenshot%202026-11-24%20101445.png)

![Alamat interface Misato](images/Screenshot%202026-11-24%20101550.png)

![Alamat interface Kaji](images/Screenshot%202026-11-24%20101606.png)

![Alamat interface Maya](images/Screenshot%202026-11-24%20101644.png)

![Alamat interface Toji](images/Screenshot%202026-11-24%20101630.png)

![Alamat interface Kaworu](images/Screenshot%202026-11-24%20101428.png)

![Alamat interface Shinji](images/Screenshot%202026-11-24%20101720.png)

![Alamat interface Rei](images/Screenshot%202026-11-24%20101154.png)

![Alamat interface Mari](images/Screenshot%202026-11-24%20101137.png)

![Alamat interface Kensuke](images/Screenshot%202026-11-24%20101708.png)

![Alamat interface Ritsuko](images/Screenshot%202026-11-24%20101656.png)

![Alamat interface Makoto](images/Screenshot%202026-11-24%20101618.png)

2. **Periksa link antar-router.** Screenshot yang tersedia menunjukkan ping dari Gendou ke beberapa router tetangga.

```bash
ping -c 1 -W 1 10.81.4.114
ping -c 1 -W 1 10.81.4.118
ping -c 1 -W 1 10.81.4.166
```

![Sebagian ping Gendou ke router tetangga](images/Screenshot%202026-11-24%20101121.png)


### Soal 3 - Routing Statis

Pulau-pulau yang terpisah: lampu mulai menyala, tapi tiap segmen masih seperti pulau terpisah. Fuyutsuki mengingatkan: bangun jalur dari Gendo ke bawah, cabang demi cabang. Hubungkan semua subnet dengan routing statis dan jumlah rute sesedikit mungkin. Router selain Gendo cukup punya satu default route ke atas dan rute untuk subnet di bawahnya. Gendo memakai default route ke NAT1. Subnet satu cabang yang bisa digabung tepat menjadi satu CIDR harus diringkas. Untuk soal 3 sampai 5, beri IP dan gateway sementara pada node uji. IP permanen dibuat di soal 6. Buktikan Armisael bisa ping ke Lilith, Sachiel, dan Comm-Net.

**Konsep.**

- Router cabang memakai default route ke router induk, lalu rute spesifik untuk subnet anak.
- Gendou merangkum subnet berurutan hanya jika cakupannya tepat dan next-hop-nya sama.
- Rute spesifik menunjuk ke alamat router anak pada link langsung.

**Langkah.**

1. **Pasang rute statis sesuai skrip.** Perintah berikut diambil dari konfigurasi router pusat dan cabang.

```bash
# Gendou
for n in 10.81.2.0/24 10.81.3.224/27 10.81.4.128/30; do ip route replace $n via 10.81.4.114; done
for n in 10.81.0.0/23 10.81.3.0/25 10.81.4.0/27 10.81.4.32/28 10.81.4.108/30 10.81.4.132/30 10.81.4.136/30; do ip route replace $n via 10.81.4.118; done
for n in 10.81.3.128/26 10.81.4.48/29 10.81.4.96/30 10.81.4.120/30 10.81.4.140/30; do ip route replace $n via 10.81.4.166; done
ip route replace 10.81.4.100/30 via 10.81.4.170
ip route replace 10.81.4.64/29 via 10.81.4.150
for n in 10.81.4.80/28 10.81.4.160/30; do ip route replace $n via 10.81.4.158; done
for n in 10.81.3.192/27 10.81.4.56/29 10.81.4.72/29 10.81.4.124/30 10.81.4.152/30; do ip route replace $n via 10.81.4.146; done

# Yui
ip route replace default via 10.81.4.117
ip route replace 10.81.0.0/23 via 10.81.4.110
ip route replace 10.81.4.32/28 via 10.81.4.138
ip route replace 10.81.4.0/27 via 10.81.4.134

# Hikari
ip route replace default via 10.81.4.113
ip route replace 10.81.3.224/27 via 10.81.4.130

# Asuka
ip route replace default via 10.81.4.165
ip route replace 10.81.3.128/26 via 10.81.4.122
ip route replace 10.81.4.48/29 via 10.81.4.142

# Fuyutsuki
ip route replace default via 10.81.4.145
ip route replace 10.81.3.192/27 via 10.81.4.126
ip route replace 10.81.4.72/29 via 10.81.4.154

# Shigeru
ip route replace default via 10.81.4.157
ip route replace 10.81.4.88/29 via 10.81.4.162
```

Screenshot Gendou hanya memperlihatkan rute jaringan yang terhubung langsung, bukan rute statis yang diminta. Output rute akhir Gendou belum tersedia. Screenshot rute Yui, Hikari, Asuka, Fuyutsuki, dan Shigeru juga berbeda dari skrip; beberapa next-hop menunjuk ke alamat router itu sendiri. Screenshot-screenshot tersebut tidak dipakai sebagai bukti konfigurasi akhir.


2. **Uji konektivitas dari Armisael.** Sebelum rute dipasang, ketiga tujuan belum dapat dicapai.

![Ping awal Armisael sebelum routing](images/Screenshot%202026-11-24%20103923.png)

Bukti ping sukses setelah konfigurasi memperlihatkan hasil untuk tiga alamat, tetapi prompt terminal tidak tampak sehingga node sumber tidak dapat dipastikan.


### Soal 4 - Akses Internet dari Geofront

Haus kabar dari dunia luar: Maya melapor bahwa semua sistem butuh update dari luar, padahal pintu keluarnya hanya Gendo. IP dari NAT1 juga bisa berganti kapan saja. Beri seluruh jaringan akses internet lewat Gendo. Konfigurasinya tidak boleh perlu diubah saat IP NAT1 berganti. Hanya traffic dari prefix internal yang keluar lewat NAT1 yang boleh diterjemahkan alamatnya, sedangkan traffic antarLAN harus tetap membawa alamat asli pengirimnya. Node yang nanti memasang paket juga harus bisa me-resolve nama domain. Selesaikan sebelum node lain memasang paket. Buktikan ping 8.8.8.8 dan ping deb.debian.org dari Armisael dan Lilith berhasil, dan tunjukkan counter rule NAT.

**Konsep.**

- MASQUERADE memakai alamat antarmuka keluar saat itu, sehingga rule tidak perlu diganti ketika alamat DHCP Gendou berubah.
- Rule dibatasi ke sumber 10.81.0.0/16 dan antarmuka keluar eth0 menuju NAT1.
- DNS resolver diperlukan untuk menerjemahkan hostname seperti deb.debian.org.

**Langkah.**

1. **Tambahkan NAT dinamis di Gendou.** Perintah ini sesuai dengan script/Gendou/soal_4.sh.

```bash
iptables -t nat -F
iptables -t nat -A POSTROUTING -s 10.81.0.0/16 -o eth0 -j MASQUERADE
iptables -t nat -S
```

![Rule MASQUERADE untuk prefix internal di Gendou](images/Screenshot%202026-11-24%20104447.png)

2. **Atur DNS dan uji akses internet.** Uji dilakukan dari Armisael dan Lilith.

```bash
echo "nameserver 8.8.8.8" > /etc/resolv.conf
ping -c 3 8.8.8.8
ping -c 3 deb.debian.org
```

![Ping 8.8.8.8 dan deb.debian.org dari Lilith berhasil](images/Screenshot%202026-11-24%20110534.png)


3. **Periksa counter NAT.**

```bash
iptables -t nat -vnL POSTROUTING
```


### Soal 5 - Firewall Gendou

Pintu depan dikunci rapat: Kaji memperingatkan Kaworu bahwa SEELE cukup mengetuk pintu depan. Gendo mengunci NAT1: boleh keluar, tidak boleh dimasuki. Di Gendo, ubah policy INPUT dan FORWARD menjadi DROP. Lalu izinkan empat hal: (a) balasan koneksi yang sudah ada, (b) traffic dari jaringan internal ke internet, (c) traffic antar-LAN, dan (d) traffic dari jaringan internal ke Gendo sendiri. Loopback dan DHCP dari NAT1 juga harus tetap jalan. Koneksi baru dari sisi NAT1 tidak boleh masuk. Soal 2 sampai 4 harus tetap jalan, dan semuanya ditulis di gendo.sh. Tunjukkan iptables -S di Gendo, dan buktikan ping 8.8.8.8 dari Armisael masih berhasil.

**Konsep.**

- Policy INPUT dan FORWARD dibuat DROP sebagai keadaan bawaan.
- Rule izin mencakup loopback, balasan koneksi ESTABLISHED,RELATED, DHCP dari NAT1, akses internal ke Gendou, koneksi internal ke internet, dan komunikasi antar-LAN.
- Tidak ada rule untuk koneksi baru dari eth0, jadi koneksi masuk baru dari NAT1 ditolak.

**Langkah.**

1. **Terapkan firewall di Gendou.** Perintah berasal dari script/Gendou/soal_5.sh.

```bash
iptables -P INPUT ACCEPT
iptables -P FORWARD ACCEPT
iptables -F

iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A INPUT -i eth0 -p udp --sport 67 --dport 68 -j ACCEPT
iptables -A INPUT -s 10.81.0.0/16 ! -i eth0 -j ACCEPT

iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A FORWARD -s 10.81.0.0/16 ! -i eth0 -o eth0 -j ACCEPT
iptables -A FORWARD -s 10.81.0.0/16 -d 10.81.0.0/16 ! -i eth0 -j ACCEPT

iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -S
```

![Policy DROP dan rule firewall Gendou](images/Screenshot%202026-11-24%20111409.png)

2. **Pastikan ping ke internet tetap berhasil.** Bukti ping sukses dari Armisael setelah firewall diterapkan belum dapat dipastikan karena screenshot ping internet yang tersedia tidak menampilkan prompt nama node.


### Soal 6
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

### Soal 7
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

### Soal 8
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

### Soal 9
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

### Soal 10
Para pilot terkunci di dalam: paginya giliran para pilot mengeluh. Unit-01, Unit-02, dan Unit-00 di Cage tidak bisa ping 8.8.8.8. Padahal Spy di Intel baik-baik saja, dan ping dari Cage ke Lilith normal. Jalankan break_nat.sh di Misato dan di Gendo. Filenya sama, dijalankan di masing-masing node. Jelaskan kenapa Cage terdampak tapi Intel tidak. Buktikan Unit-01 bisa ping 8.8.8.8, dan sebutkan di router mana alamat sumber diterjemahkan.
<<<<<<< HEAD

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

=======
## Babak 2: Sabotase dan Hantu MAGI (lanjutan)

### Soal 11 - Casper Harus Jadi Hantu

Casper harus jadi hantu: Casper adalah MAGI paling rahasia. Kalau SEELE tahu ia masih hidup, mereka tahu ke mana harus menyerang. Tidak ada perangkat lain yang boleh mem-ping Casper, termasuk yang satu switch. Casper sendiri tetap boleh mem-ping siapa saja. Layanan TCP 5000 Casper tetap hidup. Buktikan ping ke Casper dari Balthasar dan Lilith gagal, sedangkan ping dari Casper ke keduanya berhasil.

**Konsep.**

- Policy INPUT DROP membuat koneksi masuk yang tidak diizinkan tertolak, termasuk ping dari node lain.
- Rule ESTABLISHED,RELATED mengizinkan balasan ping yang dimulai Casper sendiri.
- TCP 5000 diizinkan secara eksplisit agar listener Casper tetap dapat menerima koneksi.

**Langkah.**

1. **Atur alamat, firewall, dan listener Casper.** Konfigurasi ini berasal dari script/Casper/soal_11.sh.

```bash
ip link set eth0 up
ip addr replace 10.81.4.58/29 dev eth0
ip route replace default via 10.81.4.57
echo "nameserver 8.8.8.8" > /etc/resolv.conf

if ! command -v iptables >/dev/null || ! command -v nc >/dev/null; then
  apt update && apt install -y iptables netcat-traditional
fi

iptables -P INPUT ACCEPT
iptables -F
iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A INPUT -p tcp --dport 5000 -j ACCEPT
iptables -P INPUT DROP
iptables -S

nohup sh -c 'while true; do nc -l -p 5000; done' >/dev/null 2>&1 &
```

![Aturan INPUT Casper dan listener port 5000](images/Screenshot%202026-11-24%20155659.png)

2. **Pastikan ping masuk ditolak.** Dari Balthasar dan Lilith, ping ke alamat Casper harus gagal.

```bash
# Dari Magi-Balthasar
ping -c 3 -W 1 10.81.4.58

# Dari Lilith
ping -c 3 -W 1 10.81.4.58
```

![Ping dari Balthasar ke Casper gagal](images/Screenshot%202026-11-24%20160033.png)

![Ping dari Lilith ke Casper gagal](images/Screenshot%202026-11-24%20155938.png)

3. **Pastikan Casper tetap dapat memulai koneksi.**

```bash
ping -c 3 10.81.4.59
ping -c 3 10.81.4.74
```

![Ping dari Casper ke Balthasar dan Lilith berhasil](images/Screenshot%202026-11-24%20160102.png)

4. **Pastikan layanan TCP 5000 tetap hidup.** Lilith mengirim pesan dan listener Casper menerimanya.

```bash
echo "halo casper" | nc -w 3 10.81.4.58 5000
```

![Pesan dari Lilith diterima listener Casper pada port 5000](images/Screenshot%202026-11-24%20160238.png)

### Soal 12 - Teknisi yang Kelewat Semangat

Teknisi yang kelewat semangat: seorang teknisi menjalankan script hardening di Casper lalu pulang tanpa mengecek. Paginya Casper tidak bisa ping 8.8.8.8 dan tidak bisa apt-get update. Unit-00 juga tidak bisa menyambung ke TCP 5000 Casper. Ping ke Casper tetap ditolak, dan itu memang benar. Jalankan break_fw.sh di Magi-Casper, lalu perbaiki tanpa membatalkan tujuan hardening. Casper tetap menolak semua lalu lintas masuk yang tidak diizinkan, dan policy INPUT tetap DROP. Buktikan nc dari Unit-00 ke Casper port 5000 berhasil dan apt-get update di Casper berhasil.

**Konsep.**

- Simpan rules Casper sebelum sabotase agar konfigurasi hardening yang benar dapat dipulihkan.
- Screenshot rules setelah sabotase memperlihatkan policy INPUT DROP tanpa izin TCP 5000, rule DROP untuk semua ICMP masuk, dan rule DROP untuk DNS UDP keluar pada port 53.
- Rule ICMP di INPUT membuang balasan ping ke Casper; rule DNS di OUTPUT menghalangi resolusi nama untuk apt-get. Koneksi Unit-00 ke port 5000 tidak memiliki rule INPUT ACCEPT sehingga juga tertahan.
- Pemulihan memakai rules yang disimpan sebelum sabotase. Policy INPUT tetap DROP; izin loopback, koneksi established/related, dan TCP 5000 kembali berlaku.

**Langkah.**

1. **Simpan firewall sebelum menjalankan script sabotase.** Script soal 12 menyimpan keadaan awal, lalu menjalankan break_fw.sh yang disediakan di lab. Isi script sabotase tidak disalin ke laporan.

```bash
iptables-save > /root/casper-soal11.rules
bash /root/break_fw.sh
iptables -S
```

Screenshot setelah sabotase menunjukkan rule yang menjelaskan gangguan:

```text
-P INPUT DROP
-A INPUT -p icmp -j DROP
-A OUTPUT -p udp -m udp --dport 53 -j DROP
```

![Rules Casper setelah sabotase dan ping keluar yang gagal](images/Screenshot%202026-11-24%20163604.png)

![apt-get update gagal me-resolve deb.debian.org](images/Screenshot%202026-11-24%20163149.png)

![Koneksi Unit-00 ke Casper port 5000 tertahan](images/Screenshot%202026-11-24%20163051.png)

2. **Pulihkan firewall dan rute tanpa membuka INPUT secara umum.** Perintah berikut mengikuti script/Casper/soal_12_fix.sh. Rules yang tersimpan mengembalikan izin terbatas dari Soal 11, sementara policy INPUT tetap DROP.

```bash
iptables -t nat -F
iptables -t mangle -F
iptables -P OUTPUT ACCEPT
iptables-restore < /root/casper-soal11.rules
ip route replace default via 10.81.4.57
iptables -S
```



3. **Buktikan layanan dan akses keluar pulih, sementara ping masuk tetap ditolak.**

```bash
# Di Magi-Casper
apt-get update

# Dari Unit-00
echo "halo casper" | nc -w 3 10.81.4.58 5000

# Dari Lilith
ping -c 3 -W 1 10.81.4.58
```

![Rules Casper setelah sabotase dan ping keluar yang gagal](images/Screenshot%202026-11-24%20163604.png)


## Babak 3: Mengamankan MAGI dan Zona Sensitif

### Soal 13 - Brankas Balthasar

Brankas Balthasar: Balthasar menyimpan seluruh data Geofront, tapi terlalu banyak yang bisa mengetuk pintunya, termasuk tetangga satu switch. Hanya Casper dan semua Pilot yang boleh menyambung ke TCP 5000 dan 5001. Node lain, termasuk yang satu switch, harus langsung ditolak di kedua port itu, bukan dibiarkan menggantung sampai timeout. Lalu lintas lain tidak boleh terganggu. Balthasar tetap harus bisa ping 8.8.8.8 dan menerima balasannya. Buktikan nc ke port 5000 dan 5001: Unit-01 berhasil, Lilith dan Melchior ditolak seketika.

**Konsep.**

- Sumber yang diizinkan adalah Casper (.58), Unit-01 (.66), Unit-02 (.67), Unit-00 (.68), dan Sachiel (10.81.3.130).
- Rule ACCEPT dipasang sebelum REJECT untuk kedua port. Opsi tcp-reset mengirim penolakan langsung; DROP akan membuat klien menunggu timeout.
- Policy INPUT tetap ACCEPT dan hanya port 5000/5001 yang terkena filter, sehingga koneksi lain dan ping keluar Balthasar tetap berjalan.

**Langkah.**

1. **Pasang listener dan filter di Balthasar.** Perintah berasal dari script/Balthasar/soal_13.sh.

```bash
iptables -F INPUT
iptables -A INPUT -p tcp -m multiport --dports 5000,5001 -s 10.81.4.58,10.81.4.66,10.81.4.67,10.81.4.68,10.81.3.130 -j ACCEPT
iptables -A INPUT -p tcp -m multiport --dports 5000,5001 -j REJECT --reject-with tcp-reset
iptables -S

nohup sh -c 'while true; do nc -l -p 5000; done' >/dev/null 2>&1 &
nohup sh -c 'while true; do nc -l -p 5001; done' >/dev/null 2>&1 &
```

![Rule ACCEPT dan REJECT Balthasar](images/Screenshot%202026-11-24%20175534.png)

2. **Pastikan ping keluar Balthasar tidak terganggu.**

```bash
ping -c 3 8.8.8.8
```

![Ping Balthasar ke 8.8.8.8 berhasil](images/Screenshot%202026-11-24%20175604.png)

3. **Uji Unit-01 ke kedua port.** Listener Balthasar menerima pesan Unit-01 pada port 5000. Screenshot yang tersedia belum menunjukkan keberhasilan port 5001.

```bash
echo "halo dari unit-01 5000" | nc -w 3 10.81.4.59 5000
echo "halo dari unit-01 5001" | nc -w 3 10.81.4.59 5001
```

![Pesan Unit-01 diterima pada listener Balthasar port 5000](images/Screenshot%202026-11-24%20175808.png)


4. **Buktikan Lilith dan Melchior langsung ditolak.** Pengukuran waktu memperlihatkan penolakan terjadi segera, bukan setelah timeout.

```bash
time nc -zv -w 3 10.81.4.59 5000
time nc -zv -w 3 10.81.4.59 5001
```

![Lilith ditolak seketika pada port 5000 dan 5001](images/Screenshot%202026-11-24%20175854.png)

![Melchior ditolak seketika pada port 5000 dan 5001](images/Screenshot%202026-11-24%20175919.png)

5. **Periksa counter rule.**

```bash
iptables -L INPUT -n -v --line-numbers
```

![Counter ACCEPT untuk Unit-01 dan REJECT untuk sumber lain](images/Screenshot%202026-11-24%20175954.png)

### Soal 14 - Jam Kunjungan Sang Pinguin

Jam kunjungan sang pinguin: Pen-Pen, pinguin Misato, menyimpan sesuatu yang bikin banyak orang penasaran. Ia hanya boleh dihubungi sesuai jadwal di bawah. Jadwal berlaku untuk ping dan TCP 80 ke Pen-Pen, dari mana pun asalnya. Jam komputer tidak boleh diubah.

| Kelompok | Jadwal | Keterangan |
|---|---|---|
| Pilot | 08.00 sampai 16.00 WIB | Hanya Senin sampai Jumat |
| Staf Geofront | 17.00 sampai 23.00 WIB | Setiap hari |
| Terduga Dummy System | Tidak pernah | Selalu ditolak |
| Lainnya | Bebas | Tanpa batasan |

Simpan jadwal sebagai variabel di awal script Pen-Pen, bernama PILOT_START, PILOT_STOP, PILOT_DAYS, STAF_START, dan STAF_STOP. Untuk uji, ubah variabel itu sampai jadwalnya cocok dengan jam sekarang, lalu sampai tidak cocok. Ingat, iptables membaca jam UTC, 7 jam lebih lambat dari WIB. Tunjukkan hasil ping dari Unit-01, Lilith, dan Spy pada kedua kondisi.

**Konsep.**

- WIB = UTC+7. Jadwal Pilot 08.00–16.00 WIB menjadi 01:00–09:00 UTC pada Senin–Jumat; jadwal staf 17.00–23.00 WIB menjadi 10:00–16:00 UTC setiap hari.
- Rule ACCEPT berjadwal harus berada sebelum rule DROP untuk Pilot dan Staf. Terduga Dummy System selalu di-DROP; sumber lain tidak mendapat rule pembatas.
- Variabel di awal script memudahkan pengujian jadwal tanpa mengubah jam sistem.

| Variabel | Nilai jadwal normal |
|---|---|
| PILOT_START | 01:00 UTC |
| PILOT_STOP | 09:00 UTC |
| PILOT_DAYS | Mon,Tue,Wed,Thu,Fri |
| STAF_START | 10:00 UTC |
| STAF_STOP | 16:00 UTC |

**IP yang dipakai:** Pen-Pen 10.81.3.195; Unit-01 10.81.4.66; Lilith 10.81.4.74; Spy 10.81.4.102. Alamat Pen-Pen mengikuti spreadsheet dan script Soal 14; bagian soal sebelumnya mencatat perbedaan sumber untuk alamat Pen-Pen.

**Langkah.**

1. **Siapkan Pen-Pen dan listener TCP 80.** Konfigurasi alamat dan listener berasal dari script/Pen-Pen/soal_14.sh.

```bash
ip link set eth0 up
ip addr replace 10.81.3.195/27 dev eth0
ip route replace default via 10.81.3.193
echo "nameserver 8.8.8.8" > /etc/resolv.conf
bash /root/penpen.sh
iptables -S

nohup sh -c 'while true; do echo "Welcome to $(hostname)" | nc -l -p 80 -q1; done' >/dev/null 2>&1 &
```

2. **Pasang rules berjadwal.** Isi /root/penpen.sh di proyek GNS3:

```bash
#!/bin/bash
# Jadwal dalam UTC (WIB = UTC+7)
PILOT_START=01:00
PILOT_STOP=09:00
PILOT_DAYS=Mon,Tue,Wed,Thu,Fri
STAF_START=10:00
STAF_STOP=16:00

PILOT=10.81.4.66,10.81.4.67,10.81.4.68,10.81.3.130
STAF=10.81.4.74,10.81.4.75
DUMMY=10.81.4.50,10.81.4.51,10.81.4.102

iptables -F INPUT

# Terduga Dummy System: selalu ditolak
iptables -A INPUT -s $DUMMY -p icmp --icmp-type echo-request -j DROP
iptables -A INPUT -s $DUMMY -p tcp --dport 80 -j DROP

# Pilot: hanya dalam jam pilot, Senin-Jumat
iptables -A INPUT -s $PILOT -p icmp --icmp-type echo-request -m time --timestart $PILOT_START --timestop $PILOT_STOP --weekdays $PILOT_DAYS -j ACCEPT
iptables -A INPUT -s $PILOT -p tcp --dport 80 -m time --timestart $PILOT_START --timestop $PILOT_STOP --weekdays $PILOT_DAYS -j ACCEPT
iptables -A INPUT -s $PILOT -p icmp --icmp-type echo-request -j DROP
iptables -A INPUT -s $PILOT -p tcp --dport 80 -j DROP

# Staf: hanya dalam jam staf, setiap hari
iptables -A INPUT -s $STAF -p icmp --icmp-type echo-request -m time --timestart $STAF_START --timestop $STAF_STOP -j ACCEPT
iptables -A INPUT -s $STAF -p tcp --dport 80 -m time --timestart $STAF_START --timestop $STAF_STOP -j ACCEPT
iptables -A INPUT -s $STAF -p icmp --icmp-type echo-request -j DROP
iptables -A INPUT -s $STAF -p tcp --dport 80 -j DROP
```

![Rules INPUT Pen-Pen untuk Dummy System, Pilot, dan Staf dengan jadwal UTC](images/Screenshot%202026-11-24%20181719.png)

3. **Uji kondisi jadwal cocok.** Script soal_14_cocok.sh menggeser variabel ke sekitar waktu UTC saat pengujian, tanpa mengubah jam sistem.

```bash
date -u
sed -i "s/^PILOT_START=.*/PILOT_START=$(date -u -d '-1 hour' +%H:%M)/" /root/penpen.sh
sed -i "s/^PILOT_STOP=.*/PILOT_STOP=$(date -u -d '+1 hour' +%H:%M)/" /root/penpen.sh
sed -i "s/^PILOT_DAYS=.*/PILOT_DAYS=$(date -u +%a)/" /root/penpen.sh
sed -i "s/^STAF_START=.*/STAF_START=$(date -u -d '-1 hour' +%H:%M)/" /root/penpen.sh
sed -i "s/^STAF_STOP=.*/STAF_STOP=$(date -u -d '+1 hour' +%H:%M)/" /root/penpen.sh
head -8 /root/penpen.sh
bash /root/penpen.sh
```

Screenshot yang ada memperlihatkan Lilith berhasil ping Pen-Pen dan Spy ditolak. Bukti saat jadwal cocok belum memperlihatkan Unit-01 berhasil; screenshot Unit-01 yang tersedia menunjukkan ping gagal.

![Lilith berhasil ping Pen-Pen pada satu kondisi pengujian](images/Screenshot%202026-11-24%20181309.png)

![Spy ditolak pada kondisi pengujian](images/Screenshot%202026-11-24%20181240.png)

![Unit-01 masih gagal pada kondisi yang terekam](images/Screenshot%202026-11-24%20181253.png)


4. **Uji kondisi jadwal tidak cocok.** Script soal_14_tidak.sh memindahkan jam mulai dua jam ke depan dan jam berhenti tiga jam ke depan.

```bash
date -u
sed -i "s/^PILOT_START=.*/PILOT_START=$(date -u -d '+2 hour' +%H:%M)/" /root/penpen.sh
sed -i "s/^PILOT_STOP=.*/PILOT_STOP=$(date -u -d '+3 hour' +%H:%M)/" /root/penpen.sh
sed -i "s/^STAF_START=.*/STAF_START=$(date -u -d '+2 hour' +%H:%M)/" /root/penpen.sh
sed -i "s/^STAF_STOP=.*/STAF_STOP=$(date -u -d '+3 hour' +%H:%M)/" /root/penpen.sh
head -8 /root/penpen.sh
bash /root/penpen.sh
```

Pada screenshot kondisi ini, ping dari Unit-01, Lilith, dan Spy gagal.

![Spy gagal ping Pen-Pen pada kondisi jadwal tidak cocok](images/Screenshot%202026-11-24%20181451.png)

![Lilith gagal ping Pen-Pen pada kondisi jadwal tidak cocok](images/Screenshot%202026-11-24%20181500.png)

![Unit-01 gagal ping Pen-Pen pada kondisi jadwal tidak cocok](images/Screenshot%202026-11-24%20181512.png)

5. **Kembalikan jadwal normal.** Script soal_14_asli.sh mengatur kembali nilai variabel awal.

```bash
sed -i "s/^PILOT_START=.*/PILOT_START=01:00/; s/^PILOT_STOP=.*/PILOT_STOP=09:00/; s/^PILOT_DAYS=.*/PILOT_DAYS=Mon,Tue,Wed,Thu,Fri/; s/^STAF_START=.*/STAF_START=10:00/; s/^STAF_STOP=.*/STAF_STOP=16:00/" /root/penpen.sh
bash /root/penpen.sh
```

### Soal 15 - Banjir Ping di Tokyo3-Core

Banjir ping di pusat komando: Instrumentality makin dekat, dan semua orang berebut mem-ping Tokyo3-Core. Banjir ping bisa melumpuhkannya. Batasi Tokyo3-Core agar hanya menjawab maksimal 5 ping per detik, dan buang kelebihannya. Aturan ini tidak boleh mengganggu ping di bawah batas. Aturan ini juga tidak boleh membatasi ping yang dikirim Tokyo3-Core sendiri. Pastikan rule benar-benar mengenai paket yang dituju. Periksa urutan rule dan jenis paketnya. Buktikan ping rapat dari Lilith, misalnya ping -i 0.1 -c50, sebagian hilang, dan tunjukkan counter rule pembuangan naik. Buktikan ping biasa semuanya berhasil, dengan jeda minimal 3 detik di antaranya.

**Konsep.**

- Modul limit meloloskan rata-rata 5 echo-request per detik dengan burst awal 5 paket.
- Rule ACCEPT ber-limit dipasang lebih dulu, lalu rule DROP menangani echo-request yang melebihi jatah.
- Rule hanya berada di chain INPUT dan mencocokkan ICMP echo-request, sehingga ping yang dimulai Tokyo3-Core sendiri dan balasan echo-reply tidak dibatasi.

**Langkah.**

1. **Siapkan Tokyo3-Core dan pasang pembatas.** Konfigurasi mengikuti script/Tokyo3-Core/soal_15.sh.

```bash
ip link set eth0 up
ip addr replace 10.81.4.106/30 dev eth0
ip route replace default via 10.81.4.105
echo "nameserver 8.8.8.8" > /etc/resolv.conf

iptables -F INPUT
iptables -A INPUT -p icmp --icmp-type echo-request -m limit --limit 5/second --limit-burst 5 -j ACCEPT
iptables -A INPUT -p icmp --icmp-type echo-request -j DROP
iptables -Z INPUT
iptables -S
```

![Rule limit ACCEPT diikuti DROP untuk echo-request](images/Screenshot%202026-11-24%20181949.png)

2. **Kirim ping rapat dari Lilith.** Laju 0,1 detik berarti 10 ping per detik, melebihi ambang 5 per detik.

```bash
ping -i 0.1 -c 50 10.81.4.106
```

![Ping rapat dari Lilith mengalami kehilangan paket](images/Screenshot%202026-11-24%20182056.png)

3. **Periksa counter setelah flood.** Counter DROP yang bertambah menunjukkan rule pembuangan menerima paket berlebih.

```bash
iptables -L INPUT -n -v --line-numbers
```

![Counter ACCEPT dan DROP setelah ping rapat](images/Screenshot%202026-11-24%20182045.png)

4. **Pastikan ping biasa lolos.** Jeda tiga detik berada di bawah batas.

```bash
ping -i 3 -c 5 10.81.4.106
```

![Lima ping biasa dari Lilith berhasil tanpa kehilangan paket](images/Screenshot%202026-11-24%20182150.png)

5. **Pastikan ping yang dimulai Tokyo3-Core tidak terkena rule INPUT.**

```bash
ping -i 0.1 -c 50 10.81.4.74
```

![Ping cepat dari Tokyo3-Core ke Lilith berhasil tanpa kehilangan paket](images/Screenshot%202026-11-24%20182210.png)
>>>>>>> f9b4247cb2e0cb1ce12054d54a95e629c6d0de34


### Soal 16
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

### Soal 17 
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

### Soal 18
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

### Soal 19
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

Nyalakan port 9000:

![](/images/soal_19-zeruel-port-9000.png)
![](/images/soal_19-lilith-port-9000.png)
![](/images/soal_19-armisael-port-9000.png)

Ping dari Armisael gagal:
![](/images/soal_19-armisael-zeruel-gagal.png)
![](/images/soal_19-armisal-lilith-gagal.png)

Ping dari Zeruel berhasil:
![](/images/soal_19-zeruel-seele.png)
![](/images/soal_19-zeruel-lilith.png)

### Soal 20
Uji kebakaran Geofront: NERV harus bisa dibangun ulang dengan cepat. Pilih tiga node sendiri, minimal satu router. Di tiap node, simpan dulu rule dengan iptables-save ke /root/<nama>.rules. Lalu hapus semua rule iptables termasuk tabel nat, dan hapus rute yang kamu tambahkan sendiri. Pulihkan rule dengan iptables-restore, dan pulihkan rute dengan /root/<nama>.sh. Lakukan pemulihan itu dua kali berturut-turut. Hasilnya harus sama: rule dan rute tidak dobel, dan node berfungsi seperti semula. Buktikan jumlah baris iptables -S dan iptables -t nat -S sama setelah pemulihan pertama dan kedua. Buktikan juga node itu berfungsi lagi.

Di sini, yang dilakukan pertama adalah menyimpan rules yang sudah diterapkan sebelumnya. Karena di sini, rules yang diterapkan belum ada, maka kita membuat contoh rules sebagai berikut.

Rules yang diterapkan adalah sebagai berikut.
```
iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -p icmp -j ACCEPT
```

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