// =============================================
// obj_Quiz — Event: Create
// =============================================

// Muat data soal sesuai level yang dipilih
scr_LoadQuestions(global.current_level);

// State quiz
answered      = false;       // Apakah soal ini sudah dijawab?
selected_ans  = -1;          // Jawaban yang dipilih (0-3)
show_next_btn = false;       // Tampilkan tombol "Lanjut"?
feedback_text = "";          // Teks feedback benar/salah

// Layout pilihan jawaban
opt_x  = 400;
opt_y  = [330, 390, 450, 510];   // Posisi Y tiap opsi (A,B,C,D)
opt_w  = 600;
opt_h  = 45;

// Tombol Lanjut
next_btn_x = 650;
next_btn_y = 555;
next_btn_w = 140;
next_btn_h = 40;

// Nyawa & Skor
global.quiz_lives = 2;       // Pemain mulai dengan 2 nyawa
score = 0;                   // Reset skor sesi (jika dipakai di obj_Score)

// Efek visual
show_wrong_flash = false;    // Kontrol overlay merah saat jawaban salah