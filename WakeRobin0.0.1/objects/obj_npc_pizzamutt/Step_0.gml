var player = instance_find(obj_player, 0);

playerNearby = false;

if (player != noone) {

    var npcCenterX = x + (bbox_right - bbox_left) / 2;
    var npcCenterY = y + (bbox_bottom - bbox_top) / 2;

    var playerCenterX = player.x + (player.bbox_right - player.bbox_left) / 2;
    var playerCenterY = player.y + (player.bbox_bottom - player.bbox_top) / 2;

    var distance = point_distance(
        npcCenterX, npcCenterY,
        playerCenterX, playerCenterY
    );

    if (distance <= interactionRange) {

        playerNearby = true;

        if (keyboard_check_pressed(ord("E"))) {

            // Select dialogue array
            var currentDialogue;

            if (global.hasTalked == true) {
                currentDialogue = dialogue;
            } else {
                currentDialogue = pretalkdialogue;
            }

            if (!dialogueActive) {

                if (!global.dialogueActive) {

                    dialogueActive = true;
                    dialogueIndex = 0;
                    dialogueNumber = 0;

                    global.dialogueActive = true;
                }
            }
            else {

                dialogueIndex++;

                // Check current conversation length
                if (dialogueIndex >= array_length(currentDialogue[dialogueNumber])) {

                    dialogueActive = false;
                    global.dialogueActive = false;

                    // Advance conversation, stopping at the last one
                    if (dialogueNumber < array_length(currentDialogue) - 1) {
                        dialogueNumber++;
                    }
                }

                // Update NPC name (normal dialogue only)
                if (global.hasTalked == true) {

                    if (dialogueActive && dialogueNumber == 0 && dialogueIndex == 1) {
                        npcName = "Dog";
                    } else {
                        npcName = "";
                    }
                }
            }

            // Only allow pizza interaction after talking to the other NPC
            if (global.hasTalked == true) {

                var pizza = instance_find(obj_food_pizza, 0);

                if (pizza != noone) {
                    scr_ObjectInteraction(pizza);
                }
            }
        }
    }
}