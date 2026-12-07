event_inherited()
_frame = instance_find(obj_puzzle_frame, 0);


function Incorrect() {
    _frame = instance_find(obj_puzzle_frame, 0);

    if (instance_exists(_frame)) _frame.image_blend = c_red;

    call_later(3, time_source_units_seconds, function() {
        if (instance_exists(_frame)) _frame.image_blend = c_white;
    });
}

function Correct() {
    _frame = instance_find(obj_puzzle_frame, 0);

    if (instance_exists(_frame)) _frame.image_blend = c_green;

    call_later(3, time_source_units_seconds, function() {
        if (instance_exists(_frame)) _frame.image_blend = c_white;
        mark_as_complete(true);
    });
}

