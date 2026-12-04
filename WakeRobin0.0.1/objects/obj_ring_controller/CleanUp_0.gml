if (variable_global_exists("ring_stack_controller")) {
    if (global.ring_stack_controller == id) {
        global.ring_stack_controller = noone;
    }
}