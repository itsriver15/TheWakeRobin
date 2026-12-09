var player = instance_find(obj_player, 0);

playerNearby = false;

if (player != noone) {

    // Calculate NPC center
    var npcCenterX = x + (bbox_right - bbox_left) / 2;
    var npcCenterY = y + (bbox_bottom - bbox_top) / 2;

    // Calculate player center
    var playerCenterX = player.x + (player.bbox_right - player.bbox_left) / 2;
    var playerCenterY = player.y + (player.bbox_bottom - player.bbox_top) / 2;

    var distance = point_distance(npcCenterX, npcCenterY, playerCenterX, playerCenterY);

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

            // Start dialogue
            if (!dialogueActive) {

                if (!global.dialogueActive) {

                    dialogueActive = true;
                    dialogueIndex = 0;
                    dialogueNumber = 0;

                    global.dialogueActive = true;
                }
            }
            else {

                // Advance dialogue line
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
            }

            // Change NPC name during normal dialogue
            if (global.hasTalked == true) {

                if (dialogueNumber == 0 && (dialogueIndex == 1 || dialogueIndex == 3)) {
                    npcName = "";
                }
                else {
                    npcName = "The Corny King";
                }
            }

            // Only allow hot dog interaction after talking to the other NPC
            if (global.hasTalked == true) {

                var corndog = instance_find(obj_food_hot_dog, 0);

                if (corndog != noone) {
                    scr_ObjectInteraction(corndog);
                }
            }
        }
    }
}