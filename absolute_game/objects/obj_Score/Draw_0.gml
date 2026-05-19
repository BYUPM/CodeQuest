// =============================================
// obj_Score — Event: Draw
// =============================================

// Background
draw_set_color(make_color_rgb(15, 20, 55));
draw_rectangle(0, 0, 800, 600, false);

// Panel hasil
draw_set_color(make_color_rgb(25, 35, 70));
draw_rectangle(100, 60, 700, 440, false);
draw_set_color(make_color_rgb(70, 120, 190));
draw_rectangle(100, 60, 700, 440, true);

// Judul
draw_set_font(fnt_Title);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(make_color_rgb(255, 200, 50));
draw_text(400, 115, "Hasil Quiz");

// Level yang dimainkan
draw_set_font(fnt_Normal);
draw_set_color(make_color_rgb(180, 210, 255));
draw_text(400, 155, "Level " + string(global.current_level + 1));

// Skor
draw_set_font(fnt_Title);
draw_set_color(make_color_rgb(100, 230, 130));
draw_text(400, 210, string(global.score) + " / " + string(global.total_questions));

draw_set_font(fnt_Normal);
draw_set_color(make_color_rgb(160, 210, 190));
draw_text(400, 248, "soal benar  (" + string(round(pct)) + "%)");

// Bintang (animasi)
var star_size  = 48;
var star_gap   = 20;
var total_star_w = 3 * star_size + 2 * star_gap;
var sx = 400 - total_star_w/2 + star_size/2;
var sy = 310;
for (var s = 0; s < 3; s++) {
    var anim_threshold = s * 33;
    if (star_anim > anim_threshold) {
        var local_anim = min((star_anim - anim_threshold) / 33, 1);
        var actual_x   = sx + s * (star_size + star_gap);
        if (s < stars) {
            draw_set_color(make_color_rgb(255, 210, 30));
        } else {
            draw_set_color(make_color_rgb(70, 75, 110));
        }
        draw_set_font(fnt_Title);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_alpha(local_anim);
        draw_text(actual_x, sy, (s < stars) ? "★" : "☆");
        draw_set_alpha(1);
    }
}

// Pesan
draw_set_font(fnt_Normal);
draw_set_halign(fa_center);
draw_set_color(make_color_rgb(210, 230, 255));
draw_text(400, 375, pesan);

// Info buka level
if (stars >= 2 && global.current_level + 1 < 5) {
    draw_set_color(make_color_rgb(100, 230, 130));
    draw_text(400, 415, "🔓 Level " + string(global.current_level + 2) + " telah terbuka!");
}

// --- Tombol Level Selanjutnya (kiri) ---
if (next_available) {
    var hover_left = (mouse_x > btn_left_x - btn_w/2 && mouse_x < btn_left_x + btn_w/2 &&
                      mouse_y > btn_y - btn_h/2 && mouse_y < btn_y + btn_h/2);
    draw_set_color(hover_left ? make_color_rgb(80, 180, 120) : make_color_rgb(45, 120, 70));
    draw_rectangle(btn_left_x - btn_w/2, btn_y - btn_h/2,
                   btn_left_x + btn_w/2, btn_y + btn_h/2, false);
    draw_set_color(make_color_rgb(190, 255, 200));
    draw_set_halign(fa_center);
    draw_text(btn_left_x, btn_y, "Level Selanjutnya →");
}

// --- Tombol Menu Utama (kanan) ---
var hover_right = (mouse_x > btn_right_x - btn_w/2 && mouse_x < btn_right_x + btn_w/2 &&
                   mouse_y > btn_y - btn_h/2 && mouse_y < btn_y + btn_h/2);
draw_set_color(hover_right ? make_color_rgb(70, 130, 80) : make_color_rgb(35, 80, 50));
draw_rectangle(btn_right_x - btn_w/2, btn_y - btn_h/2,
               btn_right_x + btn_w/2, btn_y + btn_h/2, false);
draw_set_color(make_color_rgb(190, 255, 200));
draw_set_halign(fa_center);
draw_text(btn_right_x, btn_y, "🏠 Menu Utama");