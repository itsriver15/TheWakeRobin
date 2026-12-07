image_blend = c_green;

var _keypad = instance_find(obj_keypad_controller, 0);

if (_keypad != noone) {
    with (_keypad) {
        setAnswerDigit("6");
    }
}