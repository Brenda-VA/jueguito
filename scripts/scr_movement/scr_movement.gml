//calcula la magnitud de un vector, recibe dos números y devuelve la magnitud del vector que representan
/* Calculamos la magnitud de la intención de movimiento, es decir, la longitud total del vector 
formado por el movimiento horizontal y vertical, se usa el teorema de Pitágoras para calcularla.
Si el jugador se mueve en una sola dirección, la magnitud será 1.
Si se mueve en diagonal, la magnitud será aproximadamente 1.4142, porque está combinando 
el movimiento horizontal y vertical simultáneamente.
Si no se mueve, la magnitud será 0              */
/// @function movement_get_magnitude(_x, _y)
/// @description Calcula la magnitud de un vector.
/// @param {Real} _x Componente horizontal.
/// @param {Real} _y Componente vertical.
/// @returns {Real} Magnitud del vector.
function movement_get_magnitude(_x, _y) {
    return sqrt(_x * _x + _y * _y); //aplica teorema de pitagoras para calcular la hipotenusa
}

/* Normalizamos el vector de movimiento para evitar que el jugador se desplace más rápido en diagonal.
Dividimos cada componente entre la magnitud total para conseguir que el vector tenga una longitud de 1,
conservando su dirección original.
Por ejemplo, si el jugador quiere moverse en diagonal hacia abajo y hacia la derecha:
    Antes de normalizar:
    _move_x = 1
    _move_y = 1

    Después de normalizar:
    _move_x = 0.7071
    _move_y = 0.7071

Así reducimos proporcionalmente ambos componentes para que la velocidad total sea la misma en todas
las direcciones.
Comprobamos que la magnitud sea mayor que 0 para evitar una división entre cero cuando el jugador
permanece quieto            */
/// @function movement_normalize(_x, _y)
/// @description Convierte un vector no nulo en un vector unitario.
/// @param {Real} _x Componente horizontal.
/// @param {Real} _y Componente vertical.
/// @returns {Struct} Vector normalizado con propiedades x e y.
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
/// @description Calcula un desplazamiento con velocidad uniforme. Usa movement_normalize(_x, _y)
/// @param {Real} _x Dirección horizontal.
/// @param {Real} _y Dirección vertical.
/// @param {Real} _speed Velocidad no negativa en píxeles por Step.
/// @returns {Struct} Desplazamiento horizontal y vertical.
/*  Aplicamos el desplazamiento calculado a la posición actual del jugador dentro de la habitación.
Las variables x e y son variables propias de GameMaker que representan la posición de la instancia.
Utilizamos += para sumar el desplazamiento a la posición actual, en lugar de reemplazarla.
Como este código se ejecuta en el evento Step, el personaje seguirá desplazándose mientras el
jugador mantenga pulsadas las teclas             */
function movement_calculate_displacement(_x, _y, _speed) {
    var _direction = movement_normalize(_x, _y);
    return {
        x: _direction.x * _speed,
        y: _direction.y * _speed
    };
}