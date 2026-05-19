// =============================================
// obj_Splash — Event: Step
// =============================================

timer++;   // Tambah timer setiap frame

// Efek fade-in: judul muncul perlahan selama 2 detik pertama
if (timer < 120) {
    alpha = timer / 120;   // 0 → 1 selama 120 frame (2 detik)
} else {
    alpha = 1;
    show_button = true;    // Setelah 2 detik, tampilkan tombol
}

// Cek klik tombol "Mulai"
if (show_button) {
    var mx = mouse_x;   // Posisi mouse X
    var my = mouse_y;   // Posisi mouse Y

    // Apakah mouse berada di area tombol DAN diklik?
    if (mouse_check_button_pressed(mb_left)) {
        if (mx > btn_x - btn_w/2 && mx < btn_x + btn_w/2 &&
            my > btn_y - btn_h/2 && my < btn_y + btn_h/2) {
            // Pindah ke Home Screen!
            scr_GotoRoom(rm_Home);
        }
    }
}