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

                    dialogueActive = true;
                    dialogueIndex = 0;

                    global.dialogueActive = true;
                }
            }
            else {

                // Advance dialogue line
                dialogueIndex++;

                // Check current conversation length
                if (dialogueIndex >= array_length(dialogue[dialogueNumber])) {

                    dialogueActive = false;
                    global.dialogueActive = false;

                    // Advance conversation, stopping at the last one
                    if (dialogueNumber < array_length(dialogue) - 1) {
                        dialogueNumber++;
                    }
                }
				if (dialogueNumber == 0 && (dialogueIndex == 7 || dialogueIndex == 14)) {
				  npcName = "Chili";
				} else if (dialogueNumber == 0 && dialogueIndex == 13){
					npcName = "You";
				}
            }
			
			//test to see if stand can activate cake object
			var snowcone = instance_find(obj_food_snow_cone, 0);
			
			if (snowcone != noone) {
				scr_ObjectInteraction(snowcone);
			
			}
        }
    }
}