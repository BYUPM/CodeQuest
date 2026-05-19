// =============================================
// obj_HighScore — Event: Draw
// Tema: Ungu galaksi, aksen magenta, tanpa spoiler
// =============================================

// Background
draw_set_color(make_color_rgb(28, 8, 48));
draw_rectangle(0, 0, 800, 600, false);

// Judul
draw_set_font(fnt_Title);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(make_color_rgb(220, 100, 255));   // Magenta soft
draw_text(400, 65, "🏆 Skor Tertinggi");

// Tombol kembali dengan hover
var back_hover = (mouse_x > 20 && mouse_x < 120 && mouse_y > 20 && mouse_y < 55);
if (back_hover) {
    draw_set_color(make_color_rgb(100, 70, 150));   // hover ungu terang
} else {
    draw_set_color(make_color_rgb(60, 30, 90));     // normal ungu gelap
}
draw_rectangle(20, 20, 120, 55, false);
draw_set_font(fnt_Normal);
draw_set_color(make_color_rgb(210, 190, 255));
draw_set_halign(fa_center);
draw_text(70, 37, "← Kembali");

// Header tabel
var row_h = 70;
var start_y = 120;
draw_set_color(make_color_rgb(50, 35, 90));
draw_rectangle(60, start_y, 740, start_y + row_h - 5, false);

draw_set_font(fnt_Normal);
draw_set_halign(fa_left);
draw_set_color(make_color_rgb(200, 180, 255));
draw_text(80, start_y + 22, "Level");
draw_set_halign(fa_center);
draw_text(580, start_y + 22, "Skor");
draw_text(680, start_y + 22, "Bintang");

// Baris tiap level
for (var i = 0; i < 5; i++) {
    var ry = start_y + row_h + i * row_h;
    var unlocked = global.level_unlocked[i];

    // Background baris (alternating)
    if (i mod 2 == 0) {
        draw_set_color(make_color_rgb(35, 25, 60));
    } else {
        draw_set_color(make_color_rgb(25, 18, 50));
    }
    draw_rectangle(60, ry, 740, ry + row_h - 5, false);

    // ===== LEVEL =====
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    draw_set_font(fnt_Normal);

    if (unlocked) {
        // Nama level normal
        draw_set_color(make_color_rgb(220, 210, 255));
        draw_text(80, ry + 22, level_names[i]);
    } else {
        // Tampilan terkunci (anti spoiler)
        draw_set_color(make_color_rgb(90, 85, 120));
        draw_text(80, ry + 22, "🔒 Terkunci");
    }

    // ===== SKOR =====
    draw_set_halign(fa_center);
    if (unlocked) {
        if (global.high_score[i] > 0) {
            draw_set_color(make_color_rgb(120, 230, 160));
            draw_text(580, ry + 22,
                string(global.high_score[i]) + " / " + string(level_q[i]));
        } else {
            draw_set_color(make_color_rgb(80, 85, 120));
            draw_text(580, ry + 22, "Belum main");
        }
    } else {
        // Level terkunci: jangan tampilkan skor sama sekali
        draw_set_color(make_color_rgb(60, 60, 80));
        draw_text(580, ry + 22, "🔒");
    }

    // ===== BINTANG =====
    if (unlocked) {
        var star_str = "";
        for (var s = 0; s < 3; s++) {
            star_str += (s < global.stars_earned[i]) ? "★" : "☆";
        }
        draw_set_color(make_color_rgb(255, 210, 60));
        draw_text(680, ry + 22, star_str);
    } else {
        // Terkunci: tidak ada bintang
        draw_set_color(make_color_rgb(60, 60, 80));
        draw_text(680, ry + 22, "🔒");
    }
}