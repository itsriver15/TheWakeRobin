function scr_ObjectInteraction(ItemCheck){
	if(!instance_exists(ItemCheck))return;
//Checks if the item can be picked up, if can, add to inventory and destroy object from map
	if (ItemCheck.CanPickup)
	{
		var inventory = instance_find(InventoryObject,0);
		
		if (inventory != noone)
		{
			inv_add(inventory.Inventory, ItemCheck.InteractableData, ItemCheck.Count);
			instance_destroy(ItemCheck);
			
			show_debug_message("Picked up a thing!");
		}
		
	}else{
		//Checks if the item is a food puzzle item
		if (ItemCheck.isFood){
			if(!ItemCheck.AlreadyInteracted){
			//Accesses the manager object in the room
			var manager = instance_find(obj_puzzle1_manager, 0);
			//If manager exists
			if (instance_exists(obj_puzzle1_manager)){
				//adds the food objects name into the player_sequence array in the manager
				array_push(manager.player_sequence, ItemCheck.PuzzleFoodName);
				show_message("Food interacted with" + ItemCheck.PuzzleFoodName);
				show_debug_message("Successfully interacted with: " + ItemCheck.PuzzleFoodName);
				//Confirms that the object has been interacted with and therefore cannot be accessed again 
				ItemCheck.AlreadyInteracted = true;
			}
		}
			
	}
		show_debug_message("Interacted with a thing!(no pickup)")}
	
	
}