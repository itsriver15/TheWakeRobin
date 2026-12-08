
var player = instance_find(obj_player, 0);

playerNearby = false;

// Check whether the player exists
if (player != noone) {

    // Calculate distance between NPC and player
    var npcCenterX = x + (bbox_right - bbox_left) / 2;
	var npcCenterY = y + (bbox_bottom - bbox_top) / 2;

	var playerCenterX = player.x + (player.bbox_right - player.bbox_left) / 2;
	var playerCenterY = player.y + (player.bbox_bottom - player.bbox_top) / 2;

	var distance = point_distance(npcCenterX, npcCenterY, playerCenterX, playerCenterY);

    if (distance <= interactionRange) {
        playerNearby = true;

        if (keyboard_check_pressed(ord("E"))) {

            // Start dialogue
            if (!dialogueActive) {

                if (!global.dialogueActive) {

                    dialogueActive = true;
                    dialogueIndex = 0;

                    global.dialogueActive = true;
                }
            }
            else {

                // Advance to the next dialogue line
                dialogueIndex++;

                // End dialogue when all lines have been displayed
                if (dialogueIndex >= array_length(dialogue)) {

                    dialogueActive = false;
                    global.dialogueActive = false;
                }
            }
        }
    }
}
