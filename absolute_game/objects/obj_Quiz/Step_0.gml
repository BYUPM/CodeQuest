// =============================================
// obj_Quiz — Event: Step
// =============================================

var mx = mouse_x;
var my = mouse_y;

// --------------------------------------------------
// 1. Jika belum menjawab: cek klik pilihan jawaban
// --------------------------------------------------
if (!answered) {
    for (var i = 0; i < 4; i++) {
        var oy = opt_y[i];
        if (mouse_check_button_pressed(mb_left)) {
            if (mx > opt_x - opt_w/2 && mx < opt_x + opt_w/2 &&
                my > oy - opt_h/2     && my < oy + opt_h/2) {

                // Simpan jawaban yang dipilih
                selected_ans = i;
                answered = true;

                // Cek kebenaran
                if (i == q_correct) {
                    // --- JAWABAN BENAR ---
                    global.score++;
                    feedback_text = "✅ Benar! " + q_explanation;
                    show_next_btn = true;   // Tampilkan tombol "Lanjut"
                } else {
                    // --- JAWABAN SALAH ---
                    global.quiz_lives--;
                    feedback_text = "❌ Salah. Jawaban yang benar: " + q_options[q_correct] + ". " + q_explanation;

                    if (global.quiz_lives <= 0) {
                        // Nyawa habis → langsung Game Over (tanpa loading)
                        room_goto(rm_GameOver);
                        exit;  // Hentikan event Step
                    } else {
                        // Masih ada nyawa → ulangi soal yang sama
                        show_next_btn = false;       // Jangan tampilkan "Lanjut"
                        answered = false;            // Boleh klik lagi
                        selected_ans = -1;
                        feedback_text = "❌ Salah. Coba lagi! (Nyawa: " + string(global.quiz_lives) + ") " + q_explanation;

                        // Aktifkan efek overlay merah
                        show_wrong_flash = true;
                        alarm[1] = 30;   // Matikan setelah 0.5 detik (asumsi room_speed 60)
                    }
                }
            }
        }
    }
}

// --------------------------------------------------
// 2. Tombol "Lanjut" (hanya muncul jika show_next_btn)
// --------------------------------------------------
if (show_next_btn && mouse_check_button_pressed(mb_left)) {
    if (mx > next_btn_x - next_btn_w/2 && mx < next_btn_x + next_btn_w/2 &&
        my > next_btn_y - next_btn_h/2  && my < next_btn_y + next_btn_h/2) {

        global.current_question++;

        if (global.current_question >= global.total_questions) {
            // Semua soal habis
            if (global.current_level == 4) {
                // Level 5 (index 4) adalah level terakhir → Credit Screen
                room_goto(rm_Credit);
            } else {
                // Bukan level terakhir → Score Screen
                room_goto(rm_Score);
            }
        } else {
            // Muat soal berikutnya
            scr_LoadQuestions(global.current_level);
            answered      = false;
            selected_ans  = -1;
            show_next_btn = false;
            feedback_text = "";
        }
    }
}