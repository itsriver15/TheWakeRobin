var player = instance_find(obj_player, 0);

playerNearby = false;

if (player != noone) {

    // Calculate NPC center
    var npcCenterX = x + (bbox_right - bbox_left) / 2;
    var npcCenterY = y + (bbox_bottom - bbox_top) / 2;

    // Calculate player center
    var playerCenterX = player.x + (player.bbox_right - player.bbox_left) / 2;
    var playerCenterY = player.y + (player.bbox_bottom - player.bbox_top) / 2;

    // Calculate distance
    var distance = point_distance(
        npcCenterX, npcCenterY,
        playerCenterX, playerCenterY
    );

    if (distance <= interactionRange) {

        playerNearby = true;

        if (keyboard_check_pressed(ord("E"))) {

            // Start dialogue
            if (!dialogueActive) {

                if (!global.dialogueActive) {

                    dialogueIndex = 0;

                    // Select dialogue based on progression
                    if (global.puzzle2complete) {
                        currentDialogue = completionDialogue;
                    }
                    else if (global.ringsCollected == 5) {
                        currentDialogue = collectedRingDialogue;
                    }
                    else if (dialogueNumber >= 1) {
                        currentDialogue = badDialogue;
                    }
                    else {
                        currentDialogue = dialogue;
                    }

                    dialogueActive = true;
                    global.dialogueActive = true;
                }
            }
            else {

                // Advance dialogue line
                dialogueIndex++;

                // Check current conversation length
                if (dialogueIndex >= array_length(currentDialogue[0])) {

                    dialogueActive = false;
                    global.dialogueActive = false;

                    // First conversation completed
                    if (currentDialogue == dialogue) {

                        dialogueNumber = 1;

                        // Clouncer's rings become visible
                        global.ringsVisible = true;
                        show_debug_message("Clouncer's rings are now visible!");
                    }

                    // Repeated dialogue before collecting all rings
                    else if (currentDialogue == badDialogue) {

                        dialogueNumber = 1;
                    }

                    // Player has collected all five rings
                    else if (currentDialogue == collectedRingDialogue) {

                        layer_set_visible("puzzle_layer_bouncer", true);
                    }

                    // Ring-stacking puzzle completed
                    else if (currentDialogue == completionDialogue) {

                        // Final dialogue completed
                    }
                }
            }
        }
    }
}