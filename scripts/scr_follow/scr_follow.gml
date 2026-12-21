/// @function follow_calculate_displacement(_source_x, _source_y, _target_x, _target_y, _stop_distance, _speed)
/// @description Calcula el desplazamiento hacia un objetivo
/// @param {Real} _source_x Posición horizontal de origen
/// @param {Real} _source_y Posición vertical de origen
/// @param {Real} _target_x Posición horizontal del objetivo
/// @param {Real} _target_y Posición vertical del objetivo
/// @param {Real} _stop_distance Distancia de parada no negativa
/// @param {Real} _speed Velocidad máxima no negativa
/// @returns {Struct} Desplazamiento calculado

function follow_calculate_displacement(
    _source_x,
    _source_y,
    _target_x,
    _target_y,
    _stop_distance,
    _speed
) {

    // 1. Calcular el vector hacia el objetivo
    var _direction_x = _target_x - _source_x;
    var _direction_y = _target_y - _source_y;

    // 2. Calcular la distancia actual
    var _distance = movement_get_magnitude(
        _direction_x,
        _direction_y
    );

    // 3. No avanzar si ya estamos suficientemente cerca
    if (_distance <= _stop_distance) {
        return {
            x: 0,
            y: 0
        };
    }

    // 4. Limitar el último desplazamiento
    var _remaining_distance = _distance - _stop_distance;

    var _effective_speed = min(
        _speed,
        _remaining_distance
    );

    // 5. Reutilizar el sistema de movimiento
    return movement_calculate_displacement(
        _direction_x,
        _direction_y,
        _effective_speed
    );
}