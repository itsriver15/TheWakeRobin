
if (dialogueActive) {

    // Dialogue box dimensions
    var boxWidth = 900;
    var boxHeight = 160;

    // Position at the bottom of the GUI
    var boxX = 683 - boxWidth / 2;
    var boxY = 769 - boxHeight - 40;

    // Draw the dialogue box background
    draw_set_color(c_black);
    draw_set_alpha(0.85);

    draw_rectangle(
        boxX,
        boxY,
        boxX + boxWidth,
        boxY + boxHeight,
        false
    );

    // Reset alpha and set text color
    draw_set_alpha(1);
    draw_set_color(c_white);

    // Draw NPC name
    draw_text(
        boxX + 30,
        boxY + 20,
        npcName
    );

    // Draw current dialogue line
    draw_text(
        boxX + 30,
        boxY + 60,
        dialogue[dialogueIndex]
    );

    // Draw advance prompt
    draw_text(
        boxX + boxWidth - 180,
        boxY + boxHeight - 35,
        "SPACE - Continue"
    );

    // Reset drawing settings
    draw_set_color(c_white);
    draw_set_alpha(1);
}
