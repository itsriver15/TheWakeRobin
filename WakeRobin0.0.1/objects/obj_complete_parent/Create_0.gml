done = false;
puzzle_id = "test";


function mark_as_complete(_complete_condition) {
    if (!_complete_condition || done) {
        return;
    }

    var _layer_name = "puzzle_layer_" + string(puzzle_id);
    var _layer_id = layer_get_id(_layer_name);

    if (_layer_id == -1) {
        show_debug_message("Puzzle layer not found: " + _layer_name);
        return;
    }

    show_debug_message("Destroying puzzle layer: " + _layer_name);
    done = true;
    layer_destroy(_layer_id);
}