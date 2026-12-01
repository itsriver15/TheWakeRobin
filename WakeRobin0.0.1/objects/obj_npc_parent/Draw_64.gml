
if (dialogueActive) {

    // Dialogue box dimensions
    var boxWidth = 1250;
    var boxHeight = 250;

    // Position at the bottom of the GUI
    var boxX = 683 - boxWidth / 2;
    var boxY = 769 - boxHeight - 40;

    // Draw the dialogue box background
    draw_set_color(c_black);
    draw_set_alpha(0.85);

    draw_rectangle(boxX, boxY, boxX + boxWidth, boxY + boxHeight, false);

    // Reset alpha and set text color
    draw_set_alpha(1);
    draw_set_color(c_white);

    // Draw NPC name
    draw_text(boxX + 20, boxY + 25, npcName);

    // Draw current dialogue line
	
    draw_text_transformed(boxX + 20, boxY + 75, dialogue[dialogueIndex], 0.7, 0.7, 0);

    // Draw advance prompt
    draw_text(boxX + boxWidth - 400, boxY + boxHeight - 35, "SPACE - Continue");

	draw_sprite_stretched(npcTalkSprite, 0, boxX + 20, boxY - sprite_get_height(npcTalkSprite), 90, 90);
    // Reset drawing settings
    draw_set_color(c_white);
    draw_set_alpha(1);
}
