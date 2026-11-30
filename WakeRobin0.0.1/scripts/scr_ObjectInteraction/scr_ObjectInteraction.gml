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
		show_debug_message("Interacted with a thing!(no pickup)")}
	
	
}