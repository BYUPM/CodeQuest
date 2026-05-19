// =============================================
// obj_LevelSelect — Event: Draw
// =============================================

// Background
draw_set_color(make_color_rgb(12, 35, 28));
draw_rectangle(0, 0, 800, 600, false);

// Judul halaman
draw_set_font(fnt_Title);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(make_color_rgb(120, 255, 180));
draw_text(400, 65, "Pilih Level");

// --- Tombol Kembali dengan hover ---
var back_hover = (mouse_x > 20 && mouse_x < 120 && mouse_y > 20 && mouse_y < 55);
if (back_hover) {
    draw_set_color(make_color_rgb(70, 180, 130));
} else {
    draw_set_color(make_color_rgb(30, 70, 60));
}
draw_rectangle(20, 20, 120, 55, false);
draw_set_font(fnt_Normal);
draw_set_color(make_color_rgb(180, 240, 220));
draw_set_halign(fa_center);
draw_text(70, 37, "← Kembali");

// --- Gambar kotak per level ---
for (var i = 0; i < num_levels; i++) {
    var col = i mod cols;
    var row = i div cols;
    var cx  = start_x + col * (cell_w + gap);
    var cy  = start_y + row * (cell_h + gap);

    var unlocked = global.level_unlocked[i];
    var stars    = global.stars_earned[i];

    // Warna kotak berdasarkan status
    if (!unlocked) {
        draw_set_color(make_color_rgb(30, 40, 45));     // abu-abu gelap
    } else if (hovered_level == i) {
        draw_set_color(make_color_rgb(70, 160, 120));   // hover terang
    } else {
        draw_set_color(make_color_rgb(25, 70, 55));     // normal terbuka
    }

    draw_rectangle(cx - cell_w/2, cy - cell_h/2, cx + cell_w/2, cy + cell_h/2, false);

    // Border
    if (unlocked) {
        draw_set_color(make_color_rgb(100, 220, 160));
    } else {
        draw_set_color(make_color_rgb(50, 60, 70));
    }
    draw_rectangle(cx - cell_w/2, cy - cell_h/2, cx + cell_w/2, cy + cell_h/2, true);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    if (!unlocked) {
        // Terkunci: gembok + teks "Terkunci"
        draw_set_font(fnt_Title);
        draw_set_color(make_color_rgb(70, 80, 100));
        draw_text(cx, cy - 10, "🔒");
        draw_set_font(fnt_Normal);
        draw_set_color(make_color_rgb(80, 90, 110));
        draw_text(cx, cy + 30, "Terkunci");
    } else {
        // Nomor level
        draw_set_font(fnt_Title);
        draw_set_color(make_color_rgb(255, 220, 80));
        draw_text(cx, cy - 30, string(i + 1));

        // Nama konsep
        draw_set_font(fnt_Normal);
        draw_set_color(make_color_rgb(190, 240, 210));
        draw_text(cx, cy, level_names[i]);

        // Bintang yang sudah diraih
        var star_str = "";
        for (var s = 0; s < 3; s++) {
            star_str += (s < stars) ? "★" : "☆";
        }
        draw_set_color(make_color_rgb(255, 210, 50));
        draw_text(cx, cy + 35, star_str);
    }
}