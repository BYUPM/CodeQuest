// =============================================
// scr_LoadQuestions(level_index)
// Memuat data soal berdasarkan level yang dipilih
// =============================================

function scr_LoadQuestions(lv) {

    // Variabel ini akan dipakai oleh obj_Quiz
    // q_text      = teks pertanyaan
    // q_options[] = 4 pilihan jawaban
    // q_correct   = index jawaban benar (0-3)
    // q_explanation = penjelasan setelah menjawab

    var q = global.current_question;   // Soal ke berapa sekarang

    // ============================================================
    // LEVEL 1: VARIABEL
    // ============================================================
    if (lv == 0) {
        global.total_questions = 3;

        if (q == 0) {
            q_text = "Bayangkan VARIABEL seperti sebuah kotak dengan nama label.\n\nKamu punya kotak bernama 'buah'. Kamu masukkan apel, lalu kamu ambil apelnya dan masukkan jeruk.\n\nApa isi kotak 'buah' sekarang?";
            q_options[0] = "Apel";
            q_options[1] = "Jeruk";
            q_options[2] = "Apel dan Jeruk";
            q_options[3] = "Kosong";
            q_correct    = 1;
            q_explanation = "Variabel hanya menyimpan SATU nilai. Saat kamu memberi nilai baru, nilai lama diganti. Seperti kotak yang hanya bisa isi satu benda!";
        }

        if (q == 1) {
            q_text = "Di sebuah toko, petugas mencatat 'jumlah_apel = 5'.\nLalu datang kiriman 3 apel, dan dia menulis: 'jumlah_apel = jumlah_apel + 3'.\n\nBerapa jumlah apel sekarang?";
            q_options[0] = "3";
            q_options[1] = "5";
            q_options[2] = "8";
            q_options[3] = "53";
            q_correct    = 2;
            q_explanation = "jumlah_apel = 5 + 3 = 8. Variabel bisa menyimpan hasil perhitungan. '=' di pemrograman artinya 'simpan nilai ini', bukan 'sama dengan' matematika!";
        }

        if (q == 2) {
            q_text = "Kamu punya variabel 'nama' berisi 'Budi'.\nTemanmu punya variabel 'nama' berisi 'Siti'.\n\nApa yang terjadi jika keduanya mencetak variabel 'nama' mereka?";
            q_options[0] = "Keduanya mencetak 'Budi'";
            q_options[1] = "Keduanya mencetak 'Siti'";
            q_options[2] = "Budi mencetak 'Budi', Siti mencetak 'Siti'";
            q_options[3] = "Terjadi error karena nama sama";
            q_correct    = 2;
            q_explanation = "Setiap variabel milik masing-masing. Seperti dua orang yang sama-sama punya dompet — isi dompetnya bisa berbeda meski namanya 'dompet'.";
        }
    }

    // ============================================================
    // LEVEL 2: KONDISI (IF-ELSE)
    // ============================================================
    if (lv == 1) {
        global.total_questions = 4;

        if (q == 0) {
            q_text = "KONDISI (if-else) seperti persimpangan jalan dengan rambu:\n\n'Jika hujan → ambil payung. Jika tidak hujan → tidak perlu payung.'\n\nMana kode yang benar untuk: 'Jika skor > 80, cetak Lulus'?";
            q_options[0] = "if skor > 80 { cetak Lulus }";
            q_options[1] = "if (skor > 80) { cetak(\"Lulus\"); }";
            q_options[2] = "jika skor lebih dari 80 maka Lulus";
            q_options[3] = "cetak(\"Lulus\") jika skor > 80";
            q_correct    = 1;
            q_explanation = "Sintaks if yang benar menggunakan tanda kurung () untuk kondisi dan kurung kurawal {} untuk isi blok perintah.";
        }

        if (q == 1) {
            q_text = "Kasir supermarket punya aturan:\n'Jika total belanja >= 200.000, beri diskon 10%. Jika tidak, harga normal.'\n\nIni adalah contoh...";
            q_options[0] = "Loop (pengulangan)";
            q_options[1] = "Variabel";
            q_options[2] = "If-Else (kondisi)";
            q_options[3] = "Fungsi";
            q_correct    = 2;
            q_explanation = "If-else adalah pengambilan keputusan berdasarkan kondisi. Mirip seperti aturan toko: 'JIKA syarat terpenuhi → lakukan A, JIKA TIDAK → lakukan B'.";
        }

        if (q == 2) {
            q_text = "Kode ini:\nif (lampu == 'merah') { berhenti(); }\nelse if (lampu == 'kuning') { hati_hati(); }\nelse { jalan(); }\n\nApa yang terjadi jika lampu berwarna HIJAU?";
            q_options[0] = "berhenti()";
            q_options[1] = "hati_hati()";
            q_options[2] = "jalan()";
            q_options[3] = "Tidak ada yang terjadi";
            q_correct    = 2;
            q_explanation = "'else' adalah kondisi 'selain itu semua'. Karena hijau bukan merah dan bukan kuning, maka blok else (jalan) yang dijalankan.";
        }

        if (q == 3) {
            q_text = "Seorang guru menulis:\n'Jika nilai >= 90: A\nJika nilai >= 80: B\nJika nilai >= 70: C\nSelainnya: D'\n\nSiswa dengan nilai 85 mendapat grade...";
            q_options[0] = "A";
            q_options[1] = "B";
            q_options[2] = "C";
            q_options[3] = "D";
            q_correct    = 1;
            q_explanation = "85 tidak >= 90, tapi 85 >= 80. Maka kondisi kedua terpenuhi → Grade B. Program memeriksa kondisi dari atas ke bawah dan berhenti di yang pertama terpenuhi.";
        }
    }

    // ============================================================
    // LEVEL 3: LOOP (PENGULANGAN)
    // ============================================================
    if (lv == 2) {
        global.total_questions = 4;

        if (q == 0) {
            q_text = "LOOP seperti mencuci piring: kamu melakukan langkah yang SAMA (sabun → gosok → bilas) untuk setiap piring.\n\nKamu punya 5 piring. Berapa kali kamu melakukan langkah mencuci?";
            q_options[0] = "1 kali";
            q_options[1] = "3 kali";
            q_options[2] = "5 kali";
            q_options[3] = "15 kali";
            q_correct    = 2;
            q_explanation = "Loop menjalankan perintah yang sama sebanyak N kali. Untuk 5 piring → 5 kali. Dalam kode: for(i = 0; i < 5; i++) { cuci_piring(); }";
        }

        if (q == 1) {
            q_text = "Kode:\nfor (i = 1; i <= 3; i++) {\n   cetak(i);\n}\n\nApa output-nya?";
            q_options[0] = "1 2 3";
            q_options[1] = "0 1 2 3";
            q_options[2] = "1 2 3 4";
            q_options[3] = "3 3 3";
            q_correct    = 0;
            q_explanation = "i mulai dari 1, naik selama i <= 3. Jadi i = 1, 2, 3. Loop berhenti ketika i mencapai 4 (karena 4 > 3).";
        }

        if (q == 2) {
            q_text = "Loop WHILE seperti menunggu bus:\n'Selama bus belum datang → terus menunggu'\n\nApa bahaya dari while(true) { } tanpa kondisi berhenti?";
            q_options[0] = "Game berjalan lebih cepat";
            q_options[1] = "Program macet selamanya (infinite loop)";
            q_options[2] = "Loop hanya jalan sekali";
            q_options[3] = "Tidak ada efek";
            q_correct    = 1;
            q_explanation = "Infinite loop adalah loop yang tidak pernah berhenti — seperti menunggu bus yang tidak pernah datang. Selalu pastikan ada kondisi keluar!";
        }

        if (q == 3) {
            q_text = "Kamu ingin mencetak angka GENAP dari 2 sampai 10.\nMana loop yang benar?";
            q_options[0] = "for (i = 2; i <= 10; i++) { cetak(i); }";
            q_options[1] = "for (i = 2; i <= 10; i += 2) { cetak(i); }";
            q_options[2] = "for (i = 0; i < 10; i++) { cetak(i); }";
            q_options[3] = "for (i = 2; i < 10; i--) { cetak(i); }";
            q_correct    = 1;
            q_explanation = "i += 2 artinya i bertambah 2 setiap iterasi (2, 4, 6, 8, 10). Opsi A mencetak 1-10, opsi C dari 0, opsi D akan loop mundur tanpa henti!";
        }
    }

    // ============================================================
    // LEVEL 4: FUNGSI
    // ============================================================
    if (lv == 3) {
        global.total_questions = 5;

        if (q == 0) {
            q_text = "FUNGSI seperti resep masak:\nKamu tulis sekali, bisa dipakai berkali-kali.\n\nApa keuntungan menggunakan fungsi?";
            q_options[0] = "Kode hanya bisa dijalankan sekali";
            q_options[1] = "Bisa dipanggil berulang kali tanpa menulis ulang kode";
            q_options[2] = "Membuat program lebih lambat";
            q_options[3] = "Hanya untuk variabel angka";
            q_correct    = 1;
            q_explanation = "Fungsi adalah kode yang diberi nama dan bisa dipanggil kapan saja. Seperti resep: tulis sekali, masak berkali-kali tanpa perlu nulis ulang!";
        }

        if (q == 1) {
            q_text = "function tambah(a, b) {\n   return a + b;\n}\nhasil = tambah(3, 4);\n\nNilai 'hasil' adalah...";
            q_options[0] = "3";
            q_options[1] = "4";
            q_options[2] = "7";
            q_options[3] = "34";
            q_correct    = 2;
            q_explanation = "'return' mengembalikan nilai dari fungsi. tambah(3, 4) → a=3, b=4 → return 3+4 = 7. Jadi hasil = 7.";
        }

        if (q == 2) {
            q_text = "Apa nama untuk nilai yang 'dikirim' ke dalam fungsi saat dipanggil?\n\nContoh: cetak_nama('Budi') → 'Budi' adalah...";
            q_options[0] = "Return value";
            q_options[1] = "Variabel global";
            q_options[2] = "Parameter / Argumen";
            q_options[3] = "Loop";
            q_correct    = 2;
            q_explanation = "Nilai yang dikirim ke fungsi disebut argumen (di tempat pemanggilan) atau parameter (di definisi fungsi). Seperti bahan masakan yang kamu kasihkan ke koki!";
        }

        if (q == 3) {
            q_text = "Kamu perlu menghitung luas 10 persegi panjang berbeda.\nMana pendekatan terbaik?";
            q_options[0] = "Tulis rumus panjang × lebar sebanyak 10 kali";
            q_options[1] = "Buat fungsi hitung_luas(p, l) lalu panggil 10 kali";
            q_options[2] = "Simpan semua di satu variabel";
            q_options[3] = "Gunakan 10 file berbeda";
            q_correct    = 1;
            q_explanation = "Fungsi menghemat penulisan kode. DRY principle: Don't Repeat Yourself. Tulis sekali, panggil berkali-kali = kode lebih rapi dan mudah diperbaiki.";
        }

        if (q == 4) {
            q_text = "function sapa(nama) {\n   return 'Halo, ' + nama + '!';\n}\n\nApa output dari: cetak(sapa('Dunia'))?";
            q_options[0] = "nama";
            q_options[1] = "Halo, nama!";
            q_options[2] = "Halo, Dunia!";
            q_options[3] = "Error";
            q_correct    = 2;
            q_explanation = "nama akan diisi dengan 'Dunia' saat fungsi dipanggil. Jadi return-nya adalah 'Halo, ' + 'Dunia' + '!' = 'Halo, Dunia!'";
        }
    }

    // ============================================================
    // LEVEL 5: ARRAY
    // ============================================================
    if (lv == 4) {
        global.total_questions = 5;

        if (q == 0) {
            q_text = "ARRAY seperti rak loker di sekolah:\nSetiap loker punya NOMOR (index) dan bisa menyimpan satu benda.\n\nLoker nomor berapa yang PERTAMA dalam array?";
            q_options[0] = "Nomor 1";
            q_options[1] = "Nomor 0";
            q_options[2] = "Nomor -1";
            q_options[3] = "Tergantung ukurannya";
            q_correct    = 1;
            q_explanation = "Hampir semua bahasa pemrograman mulai index dari 0, bukan 1. Array [A, B, C] → A ada di index 0, B di index 1, C di index 2.";
        }

        if (q == 1) {
            q_text = "buah = ['apel', 'mangga', 'jeruk', 'pisang']\n\nApa nilai dari buah[2]?";
            q_options[0] = "apel";
            q_options[1] = "mangga";
            q_options[2] = "jeruk";
            q_options[3] = "pisang";
            q_correct    = 2;
            q_explanation = "Index 0=apel, 1=mangga, 2=jeruk, 3=pisang. buah[2] = jeruk. Hati-hati, index mulai dari 0!";
        }

        if (q == 2) {
            q_text = "Kamu punya array nilai = [80, 90, 70, 85].\nBerapa panjang array ini (jumlah elemennya)?";
            q_options[0] = "3";
            q_options[1] = "4";
            q_options[2] = "5";
            q_options[3] = "85 (nilai terakhir)";
            q_correct    = 1;
            q_explanation = "Ada 4 angka di array: 80, 90, 70, 85. Panjang = 4. Tapi ingat, index tertinggi adalah 3 (bukan 4), karena mulai dari 0.";
        }

        if (q == 3) {
            q_text = "Kamu ingin mencetak semua isi array:\nnama = ['Ana', 'Budi', 'Cici']\n\nCara paling efisien adalah...";
            q_options[0] = "Cetak nama[0], nama[1], nama[2] satu per satu";
            q_options[1] = "Gunakan loop: for(i=0; i<3; i++) { cetak(nama[i]) }";
            q_options[2] = "Buat 3 variabel berbeda";
            q_options[3] = "Array tidak bisa dicetak";
            q_correct    = 1;
            q_explanation = "Loop + array adalah kombinasi sempurna! Loop otomatis mengakses setiap elemen dengan index yang berubah (i=0,1,2). Bayangkan kamu inspeksi setiap loker satu per satu!";
        }

        if (q == 4) {
            q_text = "Mengapa lebih baik pakai array daripada banyak variabel?\n\nContoh: menyimpan nilai 30 siswa.";
            q_options[0] = "Array hanya bisa simpan angka";
            q_options[1] = "Tidak ada bedanya";
            q_options[2] = "Array lebih hemat dan mudah dikelola (bisa diloop)";
            q_options[3] = "Variabel lebih cepat dari array";
            q_correct    = 2;
            q_explanation = "Bayangkan 30 loker vs 30 variabel berbeda (nilai1, nilai2, ..., nilai30). Array jauh lebih rapi! Dan kita bisa loop untuk mengakses semuanya sekaligus.";
        }
    }
}