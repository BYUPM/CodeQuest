// =============================================
// obj_Home — Event: Step
// =============================================

hovered = -1;
var mx = mouse_x;
var my = mouse_y;
var i;

// Cek hover dan klik untuk setiap tombol
for (i = 0; i < 4; i++) {
    var by = menu_y[i];
    if (mx > center_x - btn_w/2 && mx < center_x + btn_w/2 &&
        my > by - btn_h/2        && my < by + btn_h/2) {
        hovered = i;

        if (mouse_check_button_pressed(mb_left)) {
            switch (i) {
                case 0:   // Mulai Quiz → langsung ke level 1
                    global.current_level    = 0;
                    global.current_question = 0;
                    global.score            = 0;
                    scr_GotoRoom(rm_Quiz);
                    break;

                case 1:   // Pilih Level
                    scr_GotoRoom(rm_LevelSelect);
                    break;

                case 2:   // Skor Tertinggi
                    room_goto(rm_HighScore);
                    break;

                case 3:   // Keluar
                    game_end();
                    break;
            }
        }
    }
}