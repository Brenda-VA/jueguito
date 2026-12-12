//calcula la magnitud de un vector, recibe dos números y devuelve la magnitud del vector que representan
function movement_get_magnitude(_x, _y) {
    return sqrt(_x * _x + _y * _y); //aplica teorema de pitagoras para calcular la hipotenusa
}


function movement_normalize(_x, _y) {
    var _magnitude = movement_get_magnitude(_x, _y);
    //si el vector es 0, no se le da direccion
    if (_magnitude == 0) {
        return {
            x: 0,
            y: 0
        };
    }
    return {//si no es 0, se divide cada variable entre la magnitud
        x: _x / _magnitude,
        y: _y / _magnitude
    };
}

/// @function movement_calculate_displacement(_x, _y, _speed)
/// @description Calcula un desplazamiento con velocidad uniforme.
/// @param {Real} _x Dirección horizontal.
/// @param {Real} _y Dirección vertical.
/// @param {Real} _speed Velocidad no negativa en píxeles por Step.
/// @returns {Struct} Desplazamiento horizontal y vertical.
function movement_calculate_displacement(_x, _y, _speed) {

    var _direction = movement_normalize(_x, _y);

    return {
        x: _direction.x * _speed,
        y: _direction.y * _speed
    };
}