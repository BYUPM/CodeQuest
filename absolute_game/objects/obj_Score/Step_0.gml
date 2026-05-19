// =============================================
// obj_Score — Event: Step
// =============================================

var mx = mouse_x;
var my = mouse_y;

// Tombol Kiri: Level Selanjutnya (jika tersedia)
if (next_available) {
    var hover_left = (mx > btn_left_x - btn_w/2 && mx < btn_left_x + btn_w/2 &&
                      my > btn_y - btn_h/2 && my < btn_y + btn_h/2);
    if (hover_left && mouse_check_button_pressed(mb_left)) {
        // Naikkan level
        global.current_level++;
        global.current_question = 0;
        global.score = 0;
        global.quiz_lives = 2;
        scr_GotoRoom(rm_Quiz);   // pindah dengan loading
    }
}

// Tombol Kanan: Menu Utama
var hover_right = (mx > btn_right_x - btn_w/2 && mx < btn_right_x + btn_w/2 &&
                   my > btn_y - btn_h/2 && my < btn_y + btn_h/2);
if (hover_right && mouse_check_button_pressed(mb_left)) {
    room_goto(rm_Home);
}

// Animasi bintang (sudah ada, jangan diubah)
star_anim = min(star_anim + 2, 100);