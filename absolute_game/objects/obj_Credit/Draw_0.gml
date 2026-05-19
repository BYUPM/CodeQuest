// Background hitam elegan
draw_set_color(c_black);
draw_rectangle(0, 0, room_width, room_height, false);

// Teks utama
draw_set_font(fnt_Title);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(make_color_rgb(255, 215, 0));
draw_text(room_width/2, 200, "SELAMAT!");

draw_set_font(fnt_Normal);
draw_set_color(c_white);
draw_text(room_width/2, 260, "Kamu telah menamatkan game ini!");
draw_text(room_width/2, 320, "Terima kasih telah bermain");

// Credit
draw_set_color(make_color_rgb(255, 180, 100));
draw_text(room_width/2, 400, "Game oleh:");
draw_text(room_width/2, 430, "Moonspetta & Kroconut");

// Instruksi
draw_set_color(make_color_rgb(150, 150, 150));
draw_text(room_width/2, 520, "Klik di mana saja untuk kembali ke Menu Utama");