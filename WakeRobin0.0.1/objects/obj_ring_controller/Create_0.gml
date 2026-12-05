event_inherited();

puzzle_id = "bouncer";
layer_name = "puzzle_layer_bouncer";

// Slot positions relative to the controller, bottom to top.
slots = [
    { x_offset: 0, y_offset:    0, expected_ring: obj_ring_5 },
    { x_offset: 0, y_offset:  -33, expected_ring: obj_ring_4 }, 
    { x_offset: 0, y_offset:  -65, expected_ring: obj_ring_3 }, 
    { x_offset: 0, y_offset:  -92, expected_ring: obj_ring_2 }, 
    { x_offset: 0, y_offset: -120, expected_ring: obj_ring_1 }  
];

drop_tolerance_x = 45;
drop_tolerance_y = 23;

placed_rings = array_create(array_length(slots), noone);
solved = false;

function drop_ring(_ring) {
    if (solved || _ring.slot_index != -1) {
        return;
    }

    var _new_slot = -1;
    var _closest_distance = infinity;

    for (var _i = 0; _i < array_length(slots); _i++) {
        var _slot = slots[_i];
        var _dx = _ring.x - (x + _slot.x_offset);
        var _dy = _ring.y - (y + _slot.y_offset);

        if (abs(_dx) > drop_tolerance_x || abs(_dy) > drop_tolerance_y) {
            continue;
        }

        var _distance = _dx * _dx + _dy * _dy;

        if (_distance < _closest_distance) {
            _closest_distance = _distance;
            _new_slot = _i;
        }
    }

    // A miss sends the ring back to where it was picked up.
    if (_new_slot == -1) {
        _ring.x = _ring.home_x;
        _ring.y = _ring.home_y;
        return;
    }

    // An occupied slot also sends the ring back.
    if (placed_rings[_new_slot] != noone) {
        _ring.x = _ring.home_x;
        _ring.y = _ring.home_y;
        return;
    }

    var _target = slots[_new_slot];
    _ring.x = x + _target.x_offset;
    _ring.y = y + _target.y_offset;
    _ring.slot_index = _new_slot;
    placed_rings[_new_slot] = _ring;

    var _correct_order = true;

    for (var _i = 0; _i < array_length(placed_rings); _i++) {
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
    } else {
        Incorrect();
    }
}

global.ring_stack_controller = id;
show_debug_message("Ring controller ready");