// =============================================
// obj_GameOverController — Draw
// Tema: Merah gelap, ulangi langsung ke Quiz
// =============================================

draw_set_color(make_color_rgb(45, 8, 12));
draw_rectangle(0, 0, room_width, room_height, false);

// Judul
draw_set_color(make_color_rgb(255, 80, 80));
draw_set_font(fnt_Title);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(room_width/2, 150, "GAME OVER");

// Pesan
draw_set_color(c_white);
draw_set_font(fnt_Normal);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(room_width/2, 220, "Kamu kehabisan baterai!");
draw_text(room_width/2, 250, "Jangan menyerah, coba lagi ya.");

// Tombol Ulangi Level (kiri)
var btn1_x = room_width/2 - 120;
var btn1_y = 350;
var btn_w = 240;
var btn_h = 60;
var hovering1 = (mouse_x > btn1_x && mouse_x < btn1_x + btn_w &&
                 mouse_y > btn1_y && mouse_y < btn1_y + btn_h);

if (hovering1) {
    draw_set_color(make_color_rgb(255, 100, 100));
    if (mouse_check_button_pressed(mb_left)) {
        // Reset dan langsung ke Quiz dengan level yang sama
        global.quiz_lives = 2;
        global.score = 0;
        global.current_question = 0;
        room_goto(rm_Quiz);
    }
} else {
    draw_set_color(make_color_rgb(120, 15, 15));
}
draw_rectangle(btn1_x, btn1_y, btn1_x + btn_w, btn1_y + btn_h, false);
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(btn1_x + btn_w/2, btn1_y + btn_h/2, "↻ Ulangi Level");

// Tombol Menu Utama (kanan)
var btn2_x = room_width/2 - 120;
var btn2_y = 430;
var hovering2 = (mouse_x > btn2_x && mouse_x < btn2_x + btn_w &&
                 mouse_y > btn2_y && mouse_y < btn2_y + btn_h);

if (hovering2) {
    draw_set_color(make_color_rgb(200, 50, 50));
    if (mouse_check_button_pressed(mb_left)) {
        room_goto(rm_Home);
    }
} else {
    draw_set_color(make_color_rgb(90, 10, 10));
}
draw_rectangle(btn2_x, btn2_y, btn2_x + btn_w, btn2_y + btn_h, false);
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(btn2_x + btn_w/2, btn2_y + btn_h/2, "🏠 Menu Utama");

draw_set_halign(fa_left);
draw_set_valign(fa_top);