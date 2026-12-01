draw_self();

if (playerNearby && !dialogueActive) {
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);

    draw_text(x, y - 32, "Press SPACE to talk");
}