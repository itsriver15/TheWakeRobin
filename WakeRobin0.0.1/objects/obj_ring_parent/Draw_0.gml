
    draw_sprite_ext(
        sprite_index, image_index,
        x + draw_offset_x, y + draw_offset_y,
        image_xscale, image_yscale, image_angle, image_blend, image_alpha
    );


if (object_index == obj_ring_1) {
    var _bounds = get_drawn_ring_bounds();
draw_set_color(c_aqua);
draw_rectangle(
    _bounds.left,
    _bounds.top,
    _bounds.right,
    _bounds.bottom,
    true
);
    draw_set_color(c_lime);
    draw_rectangle(
        _bounds.left + pickup_offset_x,
        _bounds.top + pickup_offset_y,
        _bounds.right + pickup_offset_x,
        _bounds.bottom + pickup_offset_y,
        true
    );
    draw_set_color(c_white);
	draw_text(
    _bounds.left,
    _bounds.bottom + 16,
    "Pickup offset: " + string(pickup_offset_x)
        + ", " + string(pickup_offset_y)
);
}
