function scr_ObjectInteraction(ItemCheck)
{
    if (!instance_exists(ItemCheck)) return;

    // Checks if the item can be picked up, if can, add to inventory and destroy object from map
    if (ItemCheck.CanPickup)
    {
        var inventory = instance_find(InventoryObject, 0);

        if (inventory != noone)
        {
            inv_add(inventory.Inventory, ItemCheck.InteractableData, ItemCheck.Count);

            // Checks if the object interacted with is a ring for ring puzzle
            if (ItemCheck.isRing == true)
            {
                global.ringsCollected += 1;

                show_debug_message("Rings collected: " + string(global.ringsCollected));

                // Check if all 5 rings have been collected
                if (global.ringsCollected >= 5 && !global.ringQuestComplete)
                {
                    global.ringQuestComplete = true;

                    show_debug_message("All 5 rings collected!");

                    // Activate ring puzzle
                    layer_set_visible("puzzle_layer_bouncer", true);
                }
            }

            instance_destroy(ItemCheck);

            show_debug_message("Picked up a thing!");
        }
    }
    else{
	//Checks if the item is a food puzzle item
		if (ItemCheck.isFood){
			show_debug_message("Interacted with a thing!(Is a Food!)")
			
			if(!ItemCheck.AlreadyInteracted){
				show_debug_message("Interacted with a thing!(not interacted!)")
			//Accesses the manager object in the room
			var manager = instance_find(obj_food_puzzle1_manager, 0);
			//If manager exists
			if (instance_exists(obj_food_puzzle1_manager)){
				show_debug_message("Found puzzle1 manager!");
				//adds the food objects name into the player_sequence array in the manager
				array_push(manager.player_sequence, ItemCheck.PuzzleFoodName);
				show_message("Food interacted with" + ItemCheck.PuzzleFoodName);
				show_debug_message("Successfully interacted with: " + ItemCheck.PuzzleFoodName);
				//Confirms that the object has been interacted with and therefore cannot be accessed again 
				ItemCheck.AlreadyInteracted = true;
			}
		}
			
	}
		show_debug_message("Interacted with a thing!(no pickup)")
		
	}
	
	
}
    