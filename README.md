Nama : Muhammad Naufal Syarifuddin

NPM : 2506602896

Kelas : PBP F

Aplikasi ini merupakan portofolio pribadi saya yang saya kembangkan sebagai proyek untuk tugas PBP Semester Gasal 2026/2027. Aplikasi portofolio ini memiliki halaman dasar yang memiliki tombol untuk emnunjukan proyek, pengalaman, pendidikan, keterampilan, dan logout. 

Dalam tugas 9 ini saya menggunakan AI Gemini. Saya membangun applikasi ini dari template awal serta contoh-contoh coding flutter yang diberikan tim asdos pbp. Untuk penggunaan AI, saya gunakan AI untuk membantu pemahaman penggunaan dan koding dalam flutter dan bug fix tentang implementasi navigasi ke form model.

Pertanyaan Refleksi:
1. @JsonSerializable(fieldRename: FieldRename.snake) mengubah camelCase di Dart menjadi snake_case seperti di Django REST Framework serta memberikan compile-time type safety, sedangkan @JsonKey(includeToJson: false) mengecualikan field id saat proses serialisasi toJson() agar id yang di-generate server tidak terkirim dalam POST. Contoh bug seperti di model-model dimana dapat ada  kesalahan penulisan key atau pengiriman "id": null secara manual ke endpoint, yang dapat menyebabkan validasi DRF gagal atau membuat field seperti category diabaikan dan disimpan dengan nilai default.

2. Future diteruskan ke FutureBuilder harus di dalam initState() karena build() dapat dipanggil berulang kali setiap terjadi perubahan UI, sehingga memanggil API langsung di dalam build() akan memicu request jaringan berulang dan membuat loading spinner berkedip terus-menerus. Sementara itu, ApiClient sebaiknya melempar ApiException(statusCode, message) daripada mengembalikan null agar lapisan UI dapat membedakan penyebab kegagalan dan memberikan respons yang sesuai.

3. SessionAuthentication menyimpan status login di sisi server dan mengandalkan CSRF token, sedangkan TokenAuthentication bersifat stateless dan mengirimkan kunci token melalui header HTTP Authorization: Token <key>. myportofolio_mobile menggunakan TokenAuthentication karena mobile dapat mengelola header token tanpa cookie dengan aman, sementara SessionAuthentication tetap diaktifkan pada backend Django agar inteface HTML dan Django tetap berjalan dengan normal.

4. Job build (very_good_workflows) berperan menjalankan pemeriksaan kualitas kode secara otomatis pada setiap push atau pull request, sedangkan job build_apk bergantung pada kelulusan build untuk mengompilasi aplikasi menjadi app-release.apk dan download apk tersebut. Berkas *.g.dart dimasukkan ke .gitignore agar riwayat commit bersih dari boilerplate dan terhindar dari merge conflict.