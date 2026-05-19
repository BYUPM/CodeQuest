// Asumsi variabel 'correct_answer' dan 'selected_answer' sudah ada

if (selected_answer == correct_answer) {
    // JAWABAN BENAR
    score += 10; // Tambah skor
    audio_play_sound(snd_Correct, 1, false); // Efek suara (jika ada)
    
    // Lanjut ke soal berikutnya
    current_question_index++;
    
    // Cek jika soal habis
    if (current_question_index >= total_questions) {
        scr_GotoRoom(rm_Score); // Pindah ke score screen pakai loading
    }
} else {
    // JAWABAN SALAH
    global.quiz_lives--; // Kurangi nyawa
    audio_play_sound(snd_Wrong, 1, false); // Efek suara (jika ada)
    
    // Cek Game Over
    if (global.quiz_lives <= 0) {
        scr_GotoRoom(rm_GameOver); // Pindah ke Game Over
    } else {
        // Masih punya nyawa? Jangan increment index!
        // Biarkan index tetap sama agar soal diulang.
        // (Opsional: Bisa tambah alarm untuk efek layar merah sebentar)
        alarm[0] = room_speed * 0.5; // Contoh: alarm untuk efek visual
    }
}