 /// @description que Vaquita siga siguiendo a su objetivo

// 1. Comprobar que el objetivo continúa existiendo
if (!instance_exists(follow_target)) {
    follow_target = noone;
    exit;
}

// 2. Calcular el desplazamiento hacia el objetivo
var _displacement = follow_calculate_displacement(
    x,
    y,
    follow_target.x,
    follow_target.y,
    follow_distance,
    move_speed
);

// 3. Aplicar el desplazamiento
x += _displacement.x;
y += _displacement.y;