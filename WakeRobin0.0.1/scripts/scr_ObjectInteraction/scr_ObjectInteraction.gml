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
    else
    {
        show_debug_message("Interacted with a thing! (no pickup)");
    }
}