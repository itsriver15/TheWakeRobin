

if (keyboard_check_pressed(vk_space)) {
    var player = instance_find(obj_player, 0);

    if (player != noone) {
        var keyObject = instance_nearest(
            player.x,
            player.y,
            obj_keyObject
        );

        if (keyObject != noone) {
            var distance = point_distance(
                player.x,
                player.y,
                keyObject.x,
                keyObject.y
            );

            if (distance <= 48) {
                inv_add(global.Inventory, keyObject.Key, 1);
                instance_destroy(keyObject);
            }
        }
    }
	
	
	
	
}


/*for (var i = 0; i < array_length(Inventory); i++) {        //The temp function that when active will release a comment into the command line if it goes through the list and finds the item by its id. 
    if Inventory[i] != -1 {
        if Inventory[i][0].Id == 1 {
            show_debug_message("Player has the key!");     //Warning, will continue to print message endlessly 
        }
    }
} */