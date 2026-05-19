timer++;
// Klik tombol kembali setelah 1 detik (opsional, atau biarkan langsung bisa diklik)
if (mouse_check_button_pressed(mb_left)) {
    room_goto(rm_Home);
}