if (keyboard_check_pressed(ord("I")))
{
    inventoryOpen = !inventoryOpen;
	
	//Deselecting Item when closing Inventory
	if (!inventoryOpen)
	{
		selectedSlot = -1;
	}
}
{
	//using similar logic from Draw Gui event, the mouse can select an item to be used
    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);

    for (var i = 0; i < array_length(Inventory); i++)
    {
        var xx = 683 - ((InvWidth - 1) * InvPadding)/2
            + (i mod InvWidth) * InvPadding;

        var yy = 384 - ((InvHeight - 1) * InvPadding)/2
            + (i div InvWidth) * InvPadding;

        var sw = sprite_get_width(InvSlot);
        var sh = sprite_get_height(InvSlot);

        var left = xx - sprite_get_xoffset(InvSlot);
        var top = yy - sprite_get_yoffset(InvSlot);
        var right = left + sw;
        var bottom = top + sh;

        if (point_in_rectangle(mx, my, left, top, right, bottom))
        {
            // Only select slots containing an item
            if (Inventory[i] != -1)
            {
                // Clicking the selected item again deselects it
                if (selectedSlot == i)
                {
                    selectedSlot = -1;
                }
                else
                {
                    selectedSlot = i;
                }
            }
            else
            {
                selectedSlot = -1;
            }

            break;
        }
    }
}

//for (var i = 0; i < array_length(Inventory); i++)
//{
//    if (Inventory[i] != -1)
//    {
//        if (Inventory[i][0].Id == 1)
//        {
//            show_debug_message("Player has the key!");
//        }
//    }
//}
