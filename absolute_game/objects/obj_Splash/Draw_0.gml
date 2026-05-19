// =============================================
// obj_Splash — Event: Draw
// Tema: Ungu luar angkasa lembut, bintang cyan
// =============================================

// --- Background ---
draw_set_color(make_color_rgb(25, 10, 45));   // Ungu tua lembut
draw_rectangle(0, 0, 800, 600, false);

// --- Bintang-bintang kecil (dekorasi) ---
draw_set_color(make_color_rgb(160, 180, 255));
var i;
for (i = 0; i < 30; i++) {
    var sx = (i * 137 + 50) mod 780 + 10;
    var sy = (i * 193 + 30) mod 560 + 20;
    var sr = (i mod 3) + 1;
    draw_circle(sx, sy, sr, false);
}

// --- Judul Game (dengan efek fade) ---
draw_set_alpha(alpha);
draw_set_font(fnt_Title);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_color(make_color_rgb(80, 220, 220));   // Cyan
draw_text(400, 200, "CODE");

draw_set_color(make_color_rgb(255, 190, 60));   // Emas
draw_text(400, 260, "QUEST");

// --- Tagline ---
draw_set_font(fnt_Normal);
draw_set_color(make_color_rgb(180, 210, 240));
draw_text(400, 320, "Belajar Logika Pemrograman dengan Cara Seru!");

// --- Tombol Mulai ---
if (show_button) {
    var mx = mouse_x;
    var my = mouse_y;
    var hovering = (mx > btn_x - btn_w/2 && mx < btn_x + btn_w/2 &&
                    my > btn_y - btn_h/2 && my < btn_y + btn_h/2);

    if (hovering) {
        draw_set_color(make_color_rgb(100, 240, 240));
    } else {
        draw_set_color(make_color_rgb(60, 180, 210));
    }

    draw_rectangle(btn_x - btn_w/2, btn_y - btn_h/2,
                   btn_x + btn_w/2, btn_y + btn_h/2, false);

    draw_set_color(make_color_rgb(255, 255, 255));
    draw_set_font(fnt_Normal);
    draw_text(btn_x, btn_y, "✦  MULAI  ✦");
}

draw_set_alpha(1);