// =============================================
// obj_Quiz — Event: Draw
// Tema: Abu kebiruan (asteroid), aksen oranye
// =============================================

// --- Background ---
draw_set_color(make_color_rgb(38, 42, 55));
draw_rectangle(0, 0, 800, 600, false);

// --- Header: level dan progress ---
draw_set_font(fnt_Normal);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_set_color(make_color_rgb(180, 190, 210));
draw_text(20, 25,
    "Level " + string(global.current_level + 1) + "  |  " +
    "Soal " + string(global.current_question + 1) +
    " dari " + string(global.total_questions));

// Garis pemisah header
draw_set_color(make_color_rgb(70, 80, 110));
draw_line(20, 45, 780, 45);

// Progress bar
var progress = global.current_question / global.total_questions;
draw_set_color(make_color_rgb(40, 45, 60));
draw_rectangle(20, 55, 780, 68, false);
draw_set_color(make_color_rgb(255, 150, 60));   // Oranye
draw_rectangle(20, 55, 20 + 760 * progress, 68, false);

// --- Kotak soal ---
draw_set_color(make_color_rgb(30, 35, 50));
draw_rectangle(30, 85, 770, 300, false);
draw_set_color(make_color_rgb(70, 90, 130));
draw_rectangle(30, 85, 770, 300, true);

// Teks pertanyaan
draw_set_font(fnt_Normal);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(make_color_rgb(225, 235, 245));
draw_text_ext(50, 100, q_text, 25, 700);

// --- Gambar 4 pilihan jawaban ---
var i;
var opt_labels = ["A", "B", "C", "D"];
for (i = 0; i < 4; i++) {
    var oy = opt_y[i];

    if (answered) {
        if (i == q_correct) {
            draw_set_color(make_color_rgb(40, 130, 70));   // Hijau benar
        } else if (i == selected_ans && i != q_correct) {
            draw_set_color(make_color_rgb(150, 40, 40));   // Merah salah
        } else {
            draw_set_color(make_color_rgb(25, 30, 45));
        }
    } else {
        // Hover
        var mx2 = mouse_x;
        var my2 = mouse_y;
        if (mx2 > opt_x - opt_w/2 && mx2 < opt_x + opt_w/2 &&
            my2 > oy - opt_h/2     && my2 < oy + opt_h/2) {
            draw_set_color(make_color_rgb(70, 100, 150));
        } else {
            draw_set_color(make_color_rgb(40, 55, 90));
        }
    }

    draw_rectangle(opt_x - opt_w/2, oy - opt_h/2,
                   opt_x + opt_w/2, oy + opt_h/2, false);

    // Border
    draw_set_color(make_color_rgb(100, 140, 190));
    draw_rectangle(opt_x - opt_w/2, oy - opt_h/2,
                   opt_x + opt_w/2, oy + opt_h/2, true);

    // Huruf opsi
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    draw_set_color(make_color_rgb(255, 190, 60));
    draw_set_font(fnt_Normal);
    draw_text(opt_x - opt_w/2 + 15, oy, opt_labels[i] + ".");

    // Teks opsi
    draw_set_color(make_color_rgb(210, 225, 240));
    draw_text(opt_x - opt_w/2 + 50, oy, q_options[i]);
}

// --- Feedback setelah menjawab ---
if (answered) {
    draw_set_color(make_color_rgb(20, 25, 45));
    draw_rectangle(30, 315, 770, 390, false);
    draw_set_color(make_color_rgb(80, 110, 170));
    draw_rectangle(30, 315, 770, 390, true);

    draw_set_font(fnt_Normal);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(make_color_rgb(210, 225, 245));
    draw_text_ext(45, 325, feedback_text, 20, 710);
}

// --- Tombol "Lanjut" ---
if (show_next_btn) {
    var mx3 = mouse_x;
    var my3 = mouse_y;
    var hover_next = (mx3 > next_btn_x - next_btn_w/2 && mx3 < next_btn_x + next_btn_w/2 &&
                      my3 > next_btn_y - next_btn_h/2  && my3 < next_btn_y + next_btn_h/2);

    draw_set_color(hover_next ? make_color_rgb(100, 220, 140) : make_color_rgb(50, 160, 90));
    draw_rectangle(next_btn_x - next_btn_w/2, next_btn_y - next_btn_h/2,
                   next_btn_x + next_btn_w/2, next_btn_y + next_btn_h/2, false);

    draw_set_color(make_color_rgb(255, 255, 255));
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    var lbl = (global.current_question + 1 >= global.total_questions) 
              ? "Lihat Hasil →" 
              : "Soal Berikutnya →";
    draw_text(next_btn_x, next_btn_y, lbl);
}

// --- Gambar Baterai (Nyawa) ---
var bat_x = room_width - 120;
var bat_y = 20;
var bat_w = 30;
var bat_h = 50;
for (var j = 0; j < global.quiz_lives; j++) {
    draw_set_color(make_color_rgb(60, 180, 80));   // Badan baterai
    draw_rectangle(bat_x + (j * 40), bat_y,
                   bat_x + (j * 40) + bat_w, bat_y + bat_h, false);
    draw_set_color(make_color_rgb(120, 255, 120)); // Isi baterai
    draw_rectangle(bat_x + (j * 40) + 5, bat_y + 5,
                   bat_x + (j * 40) + bat_w - 5, bat_y + bat_h - 10, false);
    draw_set_color(make_color_rgb(240, 240, 255)); // Ujung +
    draw_rectangle(bat_x + (j * 40) + 10, bat_y - 5,
                   bat_x + (j * 40) + 20, bat_y, false);
}

// --- Overlay merah saat salah (di paling atas) ---
if (show_wrong_flash) {
    draw_set_alpha(0.4);
    draw_set_color(c_red);
    draw_rectangle(0, 0, room_width, room_height, false);
    draw_set_alpha(1);
}