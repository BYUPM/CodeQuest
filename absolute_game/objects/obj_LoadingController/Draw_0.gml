// =============================================
// obj_LoadingController — Draw (Tema Hitam Antariksa)
// =============================================

draw_set_color(c_black);
draw_rectangle(0, 0, 800, 600, false);

// Bintang statis
draw_set_color(c_white);
for (var i = 0; i < 20; i++) {
    var px = (i * 73 + 17) mod 800;
    var py = (i * 137 + 31) mod 600;
    draw_circle(px, py, 1, false);
}

// Teks "MEMUAT..." berkedip
var dot_count = (current_time div 500) mod 4;
var dots = "";
for (var j = 0; j < dot_count; j++) { dots += "."; }

draw_set_font(fnt_Title);
draw_set_color(make_color_rgb(255, 255, 0)); // Kuning
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(400, 250, "MEMUAT" + dots);

// Kata motivasi
draw_set_font(fnt_Normal);
draw_set_color(c_silver);
draw_text(400, 320, global.current_quote);

draw_set_halign(fa_left);
draw_set_valign(fa_top);