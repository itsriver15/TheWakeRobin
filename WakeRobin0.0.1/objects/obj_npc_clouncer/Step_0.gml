
var player = instance_find(obj_player, 0);

playerNearby = false;

// Check whether the player exists
if (player != noone) {

    // Calculate distance between NPC and player
    var distance = point_distance(
        x, y,
        player.x, player.y
    );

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
					global.ringsVisible = true;
			show_debug_message("Clouncer's rings are now visible!");
                }
            }
        }
    }
}
