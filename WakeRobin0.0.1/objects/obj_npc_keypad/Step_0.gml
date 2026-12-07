
var player = instance_find(obj_player, 0);

playerNearby = false;

// Check whether the player exists
if (player != noone) {

    // Calculate distance between NPC and player
    var distance = point_distance(
        x, y,
        player.x, player.y
    );

    if (distance <= interactionRange) {
        playerNearby = true;

        if (keyboard_check_pressed(ord("E"))) {
			layer_set_visible("puzzle_layer_code", true);
			var _controller = instance_find(obj_keypad_controller, 0);

if (_controller != noone) {
    show_debug_message("Controller found");
    show_debug_message("Frame exists: " + string(instance_exists(_controller._frame)));
} else {
    show_debug_message("Controller missing");
}
        }
    }
}
