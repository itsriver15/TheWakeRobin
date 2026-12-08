if (playerNearby && !dialogueActive) {
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);

    draw_text_transformed(x - 40, y - 32, "Press E to talk", .5, .5, 0);
}