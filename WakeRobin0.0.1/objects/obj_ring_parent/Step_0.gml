var _mx = mouse_x;
var _my = mouse_y;


if (!is_dragging) {
    exit;
}

draw_offset_x = _mx + drag_offset_x - x;
draw_offset_y = _my + drag_offset_y - y;

if (mouse_check_button_released(mb_left)) {
    is_dragging = false;

    var _controller = noone;
    if (variable_global_exists("ring_stack_controller")) {
        _controller = global.ring_stack_controller;
    }

    if (_controller == noone) {
        draw_offset_x = 0;
        draw_offset_y = 0;
        show_debug_message("Ring drop: controller unavailable");
        exit;
    }

    _controller.drop_ring(id);
}