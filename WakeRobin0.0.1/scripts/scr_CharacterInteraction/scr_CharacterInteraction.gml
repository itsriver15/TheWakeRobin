function scr_CharacterInteraction(CharCheck)
{
    if (!instance_exists(CharCheck)) return;
	// Start the ring quest when talking to Clouncer
	if (CharCheck.object_index == obj_npc_clouncer)
	{
		if (!global.ringsVisible)
		{
			global.ringsVisible = true;
			show_debug_message("Clouncer's rings are now visible!");
    }
}

    var inventory = instance_find(InventoryObject, 0);
	//Checks if character has a fetch quest, if not then return regular dialogue
if (CharCheck.HasFetchQuest){
    // Check whether the quest is already complete
    if (CharCheck.QuestComplete)
    {
        show_debug_message(CharCheck.QuestCompleteDialogue);
        return;
    }

    // Check whether the player has selected an item
    if (inventory == noone || inventory.selectedSlot == -1)
    {
        show_debug_message(
            CharCheck.InitialDialogue + "\nI'm looking for: " + CharCheck.RequestedItemName
        );
        return;
    }

    // Retrieve the selected item
    var selectedItem =
        inventory.Inventory[inventory.selectedSlot][0];

    // Check whether the selected item is correct
    if (selectedItem.Id == CharCheck.RequestedItemId)
    {
        // Remove the requested item if intended
        if (CharCheck.ConsumeRequestedItem)
        {
            inv_remove(inventory.Inventory, selectedItem, 1);
        }

        // Complete the quest
        CharCheck.QuestComplete = true;

        // Deselect the delivered item
        inventory.selectedSlot = -1;

        show_debug_message("Fetch quest completed!");

    }
    else
    {
        show_debug_message("WRONGGGGG");
    }
}else{
show_debug_message(CharCheck.InitialDialogue)}
}
