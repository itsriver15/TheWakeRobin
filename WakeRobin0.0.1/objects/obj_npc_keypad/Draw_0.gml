draw_self();

if (playerNearby && !dialogueActive) {
	draw_set_font(fnt_breathefire);
	
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);

    draw_text_transformed(x - 32, y - 16, "Press E to interact", .5, .5, 0);
}