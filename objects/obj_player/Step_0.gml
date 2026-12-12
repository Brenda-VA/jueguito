/// @description Actualización del movimiento del jugador.

// 1. Obtener la intención de movimiento.
var _move_x = keyboard_check(ord("D"))
            - keyboard_check(ord("A"));

var _move_y = keyboard_check(ord("S"))
            - keyboard_check(ord("W"));

// 2. Calcular el desplazamiento.
var _displacement = movement_calculate_displacement(
    _move_x,
    _move_y,
    move_speed
);

// 3. Aplicar el desplazamiento.
x += _displacement.x;
y += _displacement.y;