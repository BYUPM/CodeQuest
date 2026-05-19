// =============================================
// obj_HighScore — Event: Step
// =============================================

// --- Hover & Klik Tombol Kembali ---
var back_hover = (mouse_x > 20 && mouse_x < 120 && mouse_y > 20 && mouse_y < 55);
if (back_hover && mouse_check_button_pressed(mb_left)) {
    room_goto(rm_Home);   // langsung tanpa loading, seperti aslinya
}