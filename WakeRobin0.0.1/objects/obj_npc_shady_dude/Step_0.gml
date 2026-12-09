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

            // Start dialogue
            if (!dialogueActive) {

                if (!global.dialogueActive) {

                    dialogueIndex = 0;

                    // Select recurring dialogue based on puzzle completion
                    if (dialogueNumber >= 2) {

                        if (global.puzzle3complete) {
                            dialogue[2] = correctDialogue[0];
                        }
                        else {
                            dialogue[2] = incorrectDialogue[0];
                        }
                    }

                    dialogueActive = true;
                    global.dialogueActive = true;
                }
            }
            else {

                // Advance dialogue
                dialogueIndex++;

                // Check current conversation length
                if (dialogueIndex >= array_length(dialogue[dialogueNumber])) {

                    dialogueActive = false;
                    global.dialogueActive = false;

                    if (dialogueNumber == 0) {

                        // Mark that the player has talked to this NPC
                        global.hasTalked = true;

                        dialogueNumber = 1;
                    }

                    // Second conversation: Move to recurring dialogue
                    else if (dialogueNumber == 1) {
                        dialogueNumber = 2;
                    }

                    // Recurring conversations
                    else if (dialogueNumber == 2) {

                        // Give egg only if puzzle is complete
                        if (global.puzzle3complete && !eggGiven) {
                            inv_add(InventoryObject.Inventory, egg1, 1);
                            eggGiven = true;
                        }
                    }
                }
            }
        }
    }
}