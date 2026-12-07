is_dragging = false;
slot_index = -1;

draw_offset_x = 0;
draw_offset_y = 0;
drag_offset_x = 0;
drag_offset_y = 0;

pickup_offset_x = 0;
pickup_offset_y = 0;

if (object_index == obj_ring_1) {
    pickup_offset_x = -46;
    pickup_offset_y = -68;
}

function get_drawn_ring_bounds() {
    var _sprite = sprite_index;
    var _draw_x = x + draw_offset_x;
    var _draw_y = y + draw_offset_y;
    var _origin_x = sprite_get_xoffset(_sprite);
    var _origin_y = sprite_get_yoffset(_sprite);

    return {
        left:   _draw_x + (sprite_get_bbox_left(_sprite) - _origin_x) * image_xscale,
        top:    _draw_y + (sprite_get_bbox_top(_sprite) - _origin_y) * image_yscale,
        right:  _draw_x + (sprite_get_bbox_right(_sprite) - _origin_x) * image_xscale,
        bottom: _draw_y + (sprite_get_bbox_bottom(_sprite) - _origin_y) * image_yscale
    };
}