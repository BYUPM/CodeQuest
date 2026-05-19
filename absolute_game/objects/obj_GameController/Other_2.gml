// =============================================
// obj_GameController — Event: Game Start
// Dijalankan SEKALI saat game pertama dibuka
// =============================================

// --- Pengaturan Layar ---
display_set_gui_size(800, 600);   // Ukuran tampilan GUI
window_set_size(800, 600);        // Ukuran jendela game
window_center();                  // Tengahkan jendela di monitor

// --- Font Global ---
// Kita pakai font bawaan GameMaker, tapi kita atur ukurannya lewat draw_set_font
// (Font akan dibuat terpisah, lihat tips di bawah)

// --- Data Level (array unlock) ---
// true = terbuka, false = terkunci
global.level_unlocked[0] = true;   // Level 1 selalu terbuka
global.level_unlocked[1] = false;  // Level 2 terkunci
global.level_unlocked[2] = false;  // Level 3 terkunci
global.level_unlocked[3] = false;  // Level 4 terkunci
global.level_unlocked[4] = false;  // Level 5 terkunci

// --- Skor Tertinggi per Level ---
global.high_score[0] = 0;
global.high_score[1] = 0;
global.high_score[2] = 0;
global.high_score[3] = 0;
global.high_score[4] = 0;

// --- Bintang per Level (0, 1, 2, atau 3) ---
global.stars_earned[0] = 0;
global.stars_earned[1] = 0;
global.stars_earned[2] = 0;
global.stars_earned[3] = 0;
global.stars_earned[4] = 0;

// --- State Quiz Aktif ---
global.current_level    = 0;   // Level yang sedang dimainkan (index 0-4)
global.current_question = 0;   // Soal ke berapa sekarang
global.score            = 0;   // Skor sesi ini
global.total_questions  = 0;   // Total soal di level ini