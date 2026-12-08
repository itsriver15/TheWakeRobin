event_inherited();

puzzle_id = "bouncer";
layer_name = "puzzle_layer_bouncer";

// Slot positions relative to the controller, bottom to top.
slots = [
    { x_offset: 0, y_offset:    0, expected_ring: obj_ring_5 }, // Bottom
    { x_offset: 0, y_offset:  -39, expected_ring: obj_ring_4 },
    { x_offset: 0, y_offset:  -77, expected_ring: obj_ring_3 },
    { x_offset: 0, y_offset: -109, expected_ring: obj_ring_2 },
    { x_offset: 0, y_offset: -142, expected_ring: obj_ring_1 }  // Top
];

drop_tolerance_x = 45;
drop_tolerance_y = 23;

placed_rings = array_create(array_length(slots), noone);
solved = false;

function drop_ring(_ring) {
    if (solved || _ring.slot_index != -1) {
        return;
    }

    var _bounds = _ring.get_drawn_ring_bounds();
var _center_x = (_bounds.left + _bounds.right) * 0.5
    + _ring.pickup_offset_x;
var _center_y = (_bounds.top + _bounds.bottom) * 0.5
    + _ring.pickup_offset_y;
	
    var _top_slot = slots[array_length(slots) - 1];
    var _bottom_slot = slots[0];
    var _over_peg = point_in_rectangle(
        _center_x, _center_y,
        x - drop_tolerance_x,
        y + _top_slot.y_offset - drop_tolerance_y,
        x + drop_tolerance_x,
        y + _bottom_slot.y_offset + drop_tolerance_y
    );

    var _new_slot = -1;

    if (_over_peg) {
        for (var _i = 0; _i < array_length(placed_rings); _i++) {
            if (placed_rings[_i] == noone) {
                _new_slot = _i;
                break;
            }
        }
    }

    if (_new_slot == -1) {
        _ring.draw_offset_x = 0;
        _ring.draw_offset_y = 0;
        return;
    }

    var _target = slots[_new_slot];
    _ring.draw_offset_x += x + _target.x_offset - _center_x;
    _ring.draw_offset_y += y + _target.y_offset - _center_y;
    _ring.slot_index = _new_slot;
    placed_rings[_new_slot] = _ring;

    var _correct_order = true;

    for (var _i = 0; _i < array_length(slots); _i++) {
        var _placed_ring = placed_rings[_i];

        if (_placed_ring == noone) {
            return;
        }

        if (_placed_ring.object_index != slots[_i].expected_ring) {
            _correct_order = false;
        }
    }

    if (_correct_order) {
        solved = true;
        Correct();
		global.puzzle2complete = true;
    } else {
        Incorrect();
		for (var _i = 0; _i < array_length(placed_rings); _i++) {
    var _placed_ring = placed_rings[_i];
    _placed_ring.draw_offset_x = 0;
    _placed_ring.draw_offset_y = 0;
    _placed_ring.slot_index = -1;
    placed_rings[_i] = noone;
}
    }
}

global.ring_stack_controller = id;
show_debug_message("Ring controller ready");