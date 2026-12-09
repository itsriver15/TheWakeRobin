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

                    dialogueActive = true;
                    dialogueIndex = 0;

                    global.dialogueActive = true;
                }
				if (global.ringsCollected == 5){
						dialogueNumber = 2
						dialogueActive = true;
						} 
            }
            else {

                // Advance dialogue line
                dialogueIndex++;

                // Check current conversation length
                if (dialogueIndex >= array_length(dialogue[dialogueNumber])) {

                    dialogueActive = false;
                    global.dialogueActive = false;

                    // Clouncer's rings become visible
                    global.ringsVisible = true;
                    show_debug_message("Clouncer's rings are now visible!");

                    // Advance conversation, stopping at the last one
                    if (dialogueNumber < array_length(dialogue) - 1) {
                        dialogueNumber++;
                    }
					// Advance convo, but pulling up ring UI after seeing all 5 are collected.
					if (global.ringsCollected == 5){
						layer_set_visible("puzzle_layer_bouncer", true);}
						else{
						dialogueNumber = 1}
					
                }
            }
        }
    }
}