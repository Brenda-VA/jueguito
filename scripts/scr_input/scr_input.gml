/// @function input_get_move_direction()
/// @description Obtiene la intención de movimiento del teclado.
/// @returns {Struct} Dirección horizontal y vertical.
function input_get_move_direction() {
    var _right = keyboard_check(ord("D"));
    var _left  = keyboard_check(ord("A"));
    var _down  = keyboard_check(ord("S"));
    var _up    = keyboard_check(ord("W"));
    return {
        x: _right - _left,
        y: _down - _up
    };
}