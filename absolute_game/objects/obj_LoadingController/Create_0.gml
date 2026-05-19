// Atur agar room pindah otomatis setelah 2 detik (120 frame jika 60fps)
alarm[0] = room_speed * 2;

// Array kata-kata motivasi
global.motiv_quotes = [
    "Coding adalah seni.",
    "Jangan lupa istirahat!",
    "Logika adalah kuncinya.",
    "Eror adalah teman.",
    "Satu baris kode dalam satu waktu."
];

// Pilih kata acak
global.current_quote = global.motiv_quotes[irandom(array_length_1d(global.motiv_quotes)-1)];