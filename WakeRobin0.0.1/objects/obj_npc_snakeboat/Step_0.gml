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

            if (!dialogueActive) {

                if (!global.dialogueActive) {

                    dialogueActive = true;
                    dialogueIndex = 0;

                    global.dialogueActive = true;
                }
            }
            else {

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
				if (dialogueActive && dialogueNumber = 0 && dialogueIndex >= 5) {
					 npcName = "Charon";
				} else if (dialogueActive && dialogueNumber = 2 && dialogueIndex == 2){
					npcName = "";
				} else if (dialogueActive && dialogueNumber = 2 && dialogueIndex > 2){
					npcName = "Charon";
			
				}
            }
        }
    }
}