/// @description Coordina el movimiento del jugador.

// 1. Obtener la intención desde el sistema de entrada.
var _direction = input_get_move_direction();

// 2. Calcular el desplazamiento.
var _displacement = movement_calculate_displacement(
    _direction.x,
    _direction.y,
    move_speed
);

// 3. Aplicar el desplazamiento.
x += _displacement.x;
y += _displacement.y;