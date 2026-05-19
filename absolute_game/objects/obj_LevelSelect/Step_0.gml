// =============================================
// obj_LevelSelect — Event: Step
// =============================================

hovered_level = -1;
var mx = mouse_x;
var my = mouse_y;

// Cek hover dan klik pada kotak level
for (var i = 0; i < num_levels; i++) {
    var col = i mod cols;
    var row = i div cols;
    var cx  = start_x + col * (cell_w + gap);
    var cy  = start_y + row * (cell_h + gap);

    // Deteksi hover
    if (mx > cx - cell_w/2 && mx < cx + cell_w/2 &&
        my > cy - cell_h/2 && my < cy + cell_h/2) {
        hovered_level = i;

        // Klik hanya jika level tidak terkunci
        if (mouse_check_button_pressed(mb_left) && global.level_unlocked[i]) {
            global.current_level    = i;
            global.current_question = 0;
            global.score            = 0;
            global.quiz_lives       = 2;   // reset nyawa
            // Pindah ke Quiz (pakai loading atau langsung, sesuai preferensi)
            // Gunakan scr_GotoRoom(rm_Quiz) untuk loading, atau room_goto(rm_Quiz) langsung
            scr_GotoRoom(rm_Quiz);
        }
    }
}

// Tombol kembali (hover + klik)
var back_hover = (mouse_x > 20 && mouse_x < 120 && mouse_y > 20 && mouse_y < 55);
if (back_hover && mouse_check_button_pressed(mb_left)) {
    room_goto(rm_Home);   // langsung tanpa loading, seperti biasa
}