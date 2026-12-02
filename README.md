# Perbedaan antara linux kernel dan distro
kernel adalah core dari sistem operasi linux yang berkomunikasi langsung ke hardware, sedangkan distro adalah sebuah sistem operasi yang membungkus kernel dengan package manager, utilitas, dan antar muka pengguna

# Linux FHS beserta dengan penjelasan dan contoh kegunaannya
linux file hirarcy system, adalah suatu hirarki bentukan folder didalam linux yang akan selalu dimulai dari root (/) dan umumnya terdiri dari beberapa sub bagian yaitu
- /bin & /sbin: perintah biner penting untuk pengguna umum (/bin) dan utilitas administrasi sistem (/sbin)
- /boot: berkas yang dibutuhkan saat proses booting, seperti kernel dan bootloader
- /dev: berkas khusus yang mewakili perangkat keras seperti USB
- /etc: berkas konfigurasi sistem
- /home: direktori pribadi untuk tiap pengguna
- /lib: pustaka (libraries) yang dibutuhkan biner di /bin dan /sbin
- /mnt: mount point untuk media seperti flashdisk (di wsl ini dimount ke windows partition)
- /opt: untuk aplikasi tambahan atau aplikasi pihak ketiga
- /srv: tempat untuk meletekan file yang akan di serve oleh web (jika linux nya di jadikan web server)
- /tmp: berkas sementara yang dibuat program atau pengguna
- /usr: berisi aplikasi, library, dan dokumentasi dari pengguna yang bersifat statis dan dapat dibagikan (mirip user all di diwindows)
- /var: untuk data yang sering berubah selama sistem berjalan seperti log

# Sistem permission dan owner pada Linux
## permission 
dilinux sistem permission dibagi menjadi 3 yakni untuk 
- user
- group
- others

dengan format `rwx`, dimana r untuk `read`, w untuk `write`, dan x untuk `execute`, read memberikan izin agar bisa membaca isi dari suatu file atau dir atau menyalinya, sedangkan write memberikan izin agar bisa melakukan perubahan dari folder/file seperti membuat,menghapus,dan mengubah. sedangkan untuk execute memberikan izin untuk menjalankan suatu file executable atau masuk ke dalam folder.untuk permission yang tidak diberikan secara default akan menjadi `-`

format untuk permission ini adalah sebagai berikut
|type|user|group|others|
|----|----|-----|------|
|- (untuk file) atau d (untuk dir)|rwx|rwx|rwx

contoh
```
drwxr-xr-x
```
berarti type nya adalah file dan untuk user owner memiliki izin penuh, sedangkan untuk grup dan others hanya bisa membaca,menyalin,dan masuk ke folder, untuk membacanya permission nya di bagi menjadi tidak bagian setelah huruf d pertama atau jika dopecah seperti `jenis: d, user: rwx, group: r-x,others: r-x` yang jiak digabung seperti contoh diatas, selain itu untuk menerapkan permission ke file/folder menggunakan command 
```
$ chmod 755 <folder/file>
```
untuk angka 755 itu sendiri sebenarnya merupakan bentuk numeric dari 
- r: 4
- w: 2
- x: 1 
- -: 0

sehingga jika ingin membuat agar user hanya bisa write dan yang lainya tidak memiliki izin apa - apa menggunakan `chmod 400`, untuk membuat bisa read dan execute maka tinggal dijumlahkan 4 + 1 yakni 5 dengan sehingga `chmod 500`.
selain itu ada juga bentukan bentukan lain mengunakan symbolic mode dengan contoh berikut 

```
chmod a=r, u+wx, g+r, o+r <file/folder>
```

operator `+` untuk menambah permission `-` untuk menhapus permission dan `=` untuk menimpa permission, dan untuk `a` untuk all, `u` untuk user owner, `g` untuk group, dan `o` untuk others.

## Ownership 
ownership adalah kempemilikan file atau folder berdasarkan pengguna atau grup, yang dapat dilihat ketika menjalan kan perintah `ls -la`, dengan contoh seperti dibawah ini

```
<permisssion> <user>:<group> <file/folder>
```

untuk mengubah ownerhsip ini cukup menggunakan command 
```
$ chown <user>:<group> <file/folder>
```

# Perbedaan antara bash, sh dan jenis-jenis shell lain
perbedaan utama antara bash,sh dan shell lain seperti zsh adalah, kelengkapan fitur interaktif serta standard kompatibilitas 


- SH: Sangat minim (tanpa auto-complete canggih atau riwayat perintah) 
- BASH: Lengkap (ada tab-completion, riwayat perintah, alias)
- ZSH: Sangat canggih (auto-suggestion, koreksi ejaan, theme dan plugin seperti Oh My Zsh).


# Prinsip enkripsi pada SSH
didalam ssh enskripsi dilakukan dengan melalui asymtric key, dimana nantinya server ssh akan membuat sebuah key hosts yang akan di simpan oleh client umumnya kedalam `known_hosts` file, kemudian client akan melakukan pencocokan dari private key milik hosts dengan public key yang diberikan oleh hosts, kemudian ketika pengguna mengakses ssh maka secara default akan menggunakan password authentication, tetapi pengguna atau client juga dapat menggunakan kunci asymetric sendiri yang nantinya akan disimpan disisi server

# Perbedaan antara HTTP dan HTTPS
http merupakan protokol default untuk web server agar dapat melakukan transfer data yang umumnya merupakan web content, akan tetapi http memiliki 1 kekurangan yakni semua request yang dikirimkan tidak dienskripsi terlebih dahulu, sehingga membuat rentan dibaca oleh orang lain yang memberikan akses ke jaringan, sedangkan htttps merupakan protokol https yang lebuh secure karena proses transfer datanya dilakukan enskripsi menggunakan asymetric keys, mirip seperti ssh

# Docker OCI Compliance Standard
docker Open Container Initiative, merupakan suatu standard atau spesifikasi yang harus dipenuhi agar dapat mencapai kompatibilitas antar container apps

# Perbedaan antara Container dan VM
secara garis besar conatiner hanya berjalan diatas OS dengan membuat suatu isolasi seperti vm akan tetapi untuk kernelnya sendiri container apps seperti docker menggunakan kernel bawaan host itu sendiri, sedangkan vm benar - benar memuat kernel OS nya secara penuh dan sangat sulit untuk di control dari luar. selain itu perbedaan utamanya adalah dalam hal manajemen dan kecepatan dalam menjalankan antara container dan VM dimana container jauh lebih cepat karena tidak menginstall penuh OS.

# Definisi dan manfaat dari image layer pada docker
image layer pada docker merupakan tahapan - tahapam yang akan dieksekusi selama pembuatan image berlangsung, untuk dapat melihat layer ini umumnya didefinisikan langsung didalam file `Dockerfile`, dan setiap layer juga memiliki stage nya sendiri sehingaa layer pada setiap stage hanya dapat beekerja didalam stage nya itu sendiri

# Kegunaan dari penggunaan docker volume dan network beserta contohnya
docker volume dapat digunakan untuk menghubungkan docker agar memiki persist storage bahkan ketika container nya telah dihapus, selain itu docker volume ini juga dapat di mounting langsung ke host sehingga bisa share file antara host dengan docker container

untuk network sendiri didocker merupakan semacam config untuk virtual network sehingga user dapat mengkustom jaringan yang dapat diakses oleh container

# Definisi dan tujuan dari penggunaan web server dan reverse-proxy
web server umumnya diguakan untuk menyajikan content web sehingga ketika pengguna mengakses url atau domain yang telahh di atur sebelumnya maka pengguna akan mendapatkn kontent dari web yang di server oleh web sever, untuk reverse proxy sendiri merupakan kebalikan dari proxy, jika proxy membuat delegasi jaringan 1 arah, maka reverse proxy adalah proses dimana suatu rquest yang masuk ke dalam sautu jaringan akan diarahkan ke service tertentu sebagai contoh 1 vps bisa memiliki 2 web dengan domain yabg berbeda, yang menjadi kunci utamanya adalah domain yang akan mengaksesS
