/// @description Inicialización de Vaquita

// Configuración de movimiento
move_speed = 1.6;

// Distancia que debe mantener respecto a su objetivo
follow_distance = 48;

// Instancia a la que debe seguir
follow_target = noone;

/// @description Asigna la instancia que Vaquita debe de seguir, como al jugador por ejemplo
set_follow_target = function(_target) {
    if (_target == noone) {
        follow_target = noone;
        return;
    }
    if (instance_exists(_target)) {
        follow_target = _target;
    }
};
