// =============================================
// obj_LevelSelect — Event: Create
// =============================================

num_levels = 5;       // Total level
cols       = 3;       // Kolom grid (3 per baris)
cell_w     = 160;     // Lebar kotak level
cell_h     = 130;     // Tinggi kotak level
gap        = 25;      // Jarak antar kotak
start_x    = 400 - (cols * (cell_w + gap) - gap) / 2 + cell_w/2;
start_y    = 250;     // Posisi Y baris pertama

hovered_level = -1;

// Nama tiap level
level_names[0] = "Variabel";
level_names[1] = "Kondisi";
level_names[2] = "Loop";
level_names[3] = "Fungsi";
level_names[4] = "Array";

// Jumlah soal tiap level (untuk informasi, bisa dipakai nanti)
level_questions[0] = 3;
level_questions[1] = 4;
level_questions[2] = 4;
level_questions[3] = 5;
level_questions[4] = 5;