// =============================================
// obj_Home — Event: Draw
// Tema: Biru malam, hover tidak menyilaukan
// =============================================

// Background gradient manual
for (var i = 0; i < 600; i++) {
    var t = i / 600;
    var r = lerp(12, 25, t);
    var g = lerp(12, 30, t);
    var b = lerp(42, 80, t);
    draw_set_color(make_color_rgb(r, g, b));
    draw_line(0, i, 800, i);
}

// Judul
draw_set_font(fnt_Title);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(make_color_rgb(140, 210, 255));   // Biru es
draw_text(400, 80, "CodeQuest");

// Garis dekorasi
draw_set_color(make_color_rgb(80, 160, 220));
draw_rectangle(200, 105, 600, 108, false);

// Subtitle
draw_set_font(fnt_Normal);
draw_set_color(make_color_rgb(180, 220, 255));
draw_text(400, 135, "Belajar Pemrograman Lewat Teka-Teki");

// Tombol menu
for (var i = 0; i < 4; i++) {
    var by = menu_y[i];

    if (hovered == i) {
        // Hover: lebih gelap agar teks kontras
        draw_set_color(make_color_rgb(50, 120, 200));
        draw_rectangle(center_x - btn_w/2 - 2, by - btn_h/2 - 2,
                       center_x + btn_w/2 + 2, by + btn_h/2 + 2, false);
        draw_set_color(make_color_rgb(70, 140, 220));   // isi hover
    } else {
        draw_set_color(make_color_rgb(35, 70, 120));    // normal
    }

    draw_rectangle(center_x - btn_w/2, by - btn_h/2,
                   center_x + btn_w/2, by + btn_h/2, false);

    // Teks tombol
    if (hovered == i) {
        draw_set_color(make_color_rgb(20, 30, 60));    // teks gelap saat hover
    } else {
        draw_set_color(make_color_rgb(220, 235, 255)); // teks terang normal
    }
    draw_set_font(fnt_Normal);
    draw_text(center_x, by, menu_labels[i]);
}

// Versi game
draw_set_color(make_color_rgb(100, 130, 170));
draw_set_halign(fa_right);
draw_text(790, 585, "v1.0");
draw_set_halign(fa_center);

// Coming Soon
var cs_x = room_width - 100;
var cs_y = room_height - 120;
draw_set_color(make_color_rgb(50, 55, 80));
draw_circle(cs_x, cs_y, 40, false);
draw_rectangle(cs_x - 40, cs_y + 30, cs_x + 40, cs_y + 90, false);
draw_set_color(make_color_rgb(170, 180, 210));
draw_set_font(fnt_Normal);
draw_set_halign(fa_center);
draw_text(cs_x, cs_y + 110, "Coming Soon");