// =============================================
// obj_Score — Event: Create
// =============================================

var lv = global.current_level;
var sc = global.score;
var tq = global.total_questions;

// Hitung persentase
pct = (tq > 0) ? (sc / tq * 100) : 0;

// Tentukan jumlah bintang
if (pct >= 90) {
    stars = 3;
} else if (pct >= 60) {
    stars = 2;
} else if (pct >= 30) {
    stars = 1;
} else {
    stars = 0;
}

// Simpan skor tertinggi
if (sc > global.high_score[lv]) {
    global.high_score[lv] = sc;
}

// Simpan bintang tertinggi
if (stars > global.stars_earned[lv]) {
    global.stars_earned[lv] = stars;
}

// Buka level berikutnya jika bintang >= 2
if (stars >= 2 && lv + 1 < 5) {
    global.level_unlocked[lv + 1] = true;
}

// Pesan berdasarkan performa
if (stars == 3) {
    pesan = "Luar Biasa! Kamu sangat paham! 🎉";
} else if (stars == 2) {
    pesan = "Bagus! Terus berlatih! 💪";
} else if (stars == 1) {
    pesan = "Kamu sudah mencoba! Coba lagi ya! 🔁";
} else {
    pesan = "Jangan menyerah, belajar butuh waktu! 🌱";
}

// Tombol layout
btn_left_x = 280;   // posisi kiri (Level Selanjutnya atau kosong)
btn_right_x = 520;  // posisi kanan (Menu Utama)
btn_y = 490;
btn_w = 200;
btn_h = 50;

// Status level selanjutnya
next_available = (global.current_level + 1 < 5);   // <-- INI YANG DITAMBAHKAN

// Animasi bintang
star_anim = 0;