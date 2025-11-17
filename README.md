NAMA : AUDI MAKRUFIANTO AFETAMA
NIM : H1D023037
SHIFT : C
TUGAS : 7

--PENJELASAN KODE--

shared_preferences: ^2.2.0 : Pustaka ini ditambahkan ke dalam dependencies untuk memungkinkan aplikasi menyimpan data sederhana (tipe data primitif seperti String, Int, Bool) ke dalam memori perangkat secara persisten. Dalam kasus ini, library digunakan untuk menyimpan username saat pengguna berhasil login, sehingga data tersebut dapat diambil kembali di halaman lain.

MAIN DART :
- MaterialApp: Widget ini membungkus seluruh aplikasi dan mengatur konfigurasi global seperti tema (Theme) dan rute awal.
- theme: Aplikasi dikonfigurasi menggunakan Colors.teal sebagai warna utama (primary swatch) untuk memberikan tampilan antarmuka yang bersih dan profesional.
- home: const LoginPage(): Properti ini menetapkan bahwa ketika aplikasi pertama kali dijalankan, halaman yang akan ditampilkan kepada pengguna adalah halaman Login.

LOGIN PAGE : 
- Controller (TextEditingController): Dua variabel controller, _usernameController dan _passwordController, dideklarasikan untuk menangkap dan mengontrol teks yang diinputkan pengguna pada kolom username dan password.
- Penyimpanan Data (_saveUsername): Fungsi ini bersifat async (asinkron) karena operasi tulis ke memori tidak terjadi secara instan. Fungsi memanggil SharedPreferences.getInstance() untuk mengakses penyimpanan lokal, lalu menggunakan metode setString untuk menyimpan teks dari controller ke dalam memori dengan kunci (key) 'username' .
- Logika Validasi Login: Pada tombol "MASUK", terdapat logika if-else. Aplikasi memeriksa apakah teks pada username adalah 'admin' dan password adalah 'admin'.

HOMEPAGE:
- initState(): Metode siklus hidup (lifecycle) ini dijalankan pertama kali saat halaman dibuat. Di dalamnya dipanggil fungsi _loadUsername().
- Pengambilan Data (_loadUsername): Fungsi ini mengakses SharedPreferences dan menggunakan metode getString('username') untuk mengambil nilai yang tersimpan. Nilai tersebut kemudian dimasukkan ke variabel namauser .
- Pembaruan UI (setState): Penggunaan setState(() {}) sangat krusial di sini. Perintah ini memberitahu kerangka kerja Flutter bahwa ada data yang berubah (variabel namauser), sehingga Flutter akan merender ulang (rebuild) layar untuk menampilkan nama pengguna yang baru saja diambil dari memori.
- Tampilan Data: Widget Text kemudian menampilkan variabel namauser. Jika data belum termuat (null), aplikasi akan menampilkan teks default "Tamu" menggunakan operator null coalescing (??).

SIDEBAR MENU : 
- UserAccountsDrawerHeader: Berbeda dengan modul standar yang menggunakan DrawerHeader biasa, kode ini menggunakan UserAccountsDrawerHeader untuk menampilkan informasi akun (Nama dan Email admin) beserta foto profil secara otomatis dan rapi.
- Navigasi (ListTile & Navigator): Setiap menu direpresentasikan oleh ListTile. Ketika properti onTap ditekan, fungsi Navigator.push digunakan untuk menumpuk halaman baru di atas halaman saat ini, memungkinkan pengguna berpindah antar halaman (misalnya dari Home ke About) .
- Logout: Pada opsi Logout, digunakan Navigator.pushReplacement menuju LoginPage. Ini mensimulasikan proses keluar dengan mengembalikan pengguna ke layar awal aplikasi.

<img width="434" height="960" alt="Screenshot 2025-11-17 141032" src="https://github.com/user-attachments/assets/48158040-c67b-443a-9586-1858351baebd" />
<img width="436" height="959" alt="Screenshot 2025-11-17 141010" src="https://github.com/user-attachments/assets/0b343f22-1d10-47e1-9414-5f5d95f44892" />
<img width="433" height="960" alt="Screenshot 2025-11-17 140954" src="https://github.com/user-attachments/assets/a5a195a3-bf02-40f6-9173-6d0f472fa073" />

