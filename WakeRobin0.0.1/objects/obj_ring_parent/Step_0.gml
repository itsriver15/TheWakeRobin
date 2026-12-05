var _mx = mouse_x;
var _my = mouse_y;

if (slot_index == -1 && mouse_check_button_pressed(mb_left)) {
    if (point_in_rectangle(
        _mx, _my,
        bbox_left, bbox_top, bbox_right, bbox_bottom
    )) {
        is_dragging = true;

        draw_offset_x = _mx + drag_offset_x - x;
draw_offset_y = _my + drag_offset_y - y;
        drag_offset_x = x - _mx;
        drag_offset_y = y - _my;
    }
}

if (!is_dragging) {
    exit;
}

x = _mx + drag_offset_x;
y = _my + drag_offset_y;

if (mouse_check_button_released(mb_left)) {
    is_dragging = false;

    var _controller = noone;

    if (variable_global_exists("obj_ring_controller")) {
        _controller = global.obj_ring_controller;
    }

    if (_controller == noone) {
        draw_offset_x = 0;
        draw_offset_x = 0;
        show_debug_message("Ring drop: controller unavailable");
        exit;
    }

    _controller.drop_ring(id);
}