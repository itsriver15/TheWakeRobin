var _mx = mouse_x;
var _my = mouse_y;

pickup_offset_x = 0;
pickup_offset_y = 0;

if (slot_index == -1 && mouse_check_button_pressed(mb_left)) {
    var _bounds = get_drawn_ring_bounds();

    if (point_in_rectangle(
    _mx, _my,
    _bounds.left + pickup_offset_x,
    _bounds.top + pickup_offset_y,
    _bounds.right + pickup_offset_x,
    _bounds.bottom + pickup_offset_y
)) {
        is_dragging = true;
        drag_offset_x = x + draw_offset_x - _mx;
        drag_offset_y = y + draw_offset_y - _my;
    }
}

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