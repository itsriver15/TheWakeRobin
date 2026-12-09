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

            // Start dialogue
            if (!dialogueActive) {

                if (!global.dialogueActive) {

                    // First time talking to Charon
                    if (!hasTalked) {

                        currentDialogue = dialogue;
                        dialogueNumber = 0;
                    }
                    // Check whether all three puzzles are complete
                    else if (global.puzzle1complete &&
                             global.puzzle2complete &&
                             global.puzzle3complete) {

                        currentDialogue = completeDialogue;
                        dialogueNumber = 0;
                    }
                    // Player has talked to Charon, but hasn't completed the puzzles
                    else {

                        currentDialogue = incorrectDialogue;
                        dialogueNumber = 0;
                    }

                    dialogueActive = true;
                    dialogueIndex = 0;

                    global.dialogueActive = true;
                }
            }
            else {

                // Advance dialogue
                dialogueIndex++;

                // Check current conversation length
                if (dialogueIndex >= array_length(currentDialogue[dialogueNumber])) {

                    dialogueActive = false;
                    global.dialogueActive = false;

                    // Mark Charon as talked to after the introductory dialogue
                    if (currentDialogue == dialogue) {
                        hasTalked = true;
                    }

                    // If the completed dialogue was the ending dialogue, change rooms
                    if (currentDialogue == completeDialogue) {
                        room_goto(rm_end_credits_room);
                    }
                }

                // Update Charon's name
                if (dialogueActive &&
                    currentDialogue == dialogue &&
                    dialogueNumber == 0 &&
                    dialogueIndex >= 5) {

                    npcName = "Charon";
                }
                else if (dialogueActive &&
                    currentDialogue == completeDialogue &&
                    dialogueIndex == 2) {

                    npcName = "";
                }
                else if (dialogueActive &&
                    currentDialogue == completeDialogue &&
                    dialogueIndex > 2) {

                    npcName = "Charon";
                }
            }
        }
    }
}