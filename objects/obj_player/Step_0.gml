// Movimiento básico del jugador

/* Comprobamos qué teclas está pulsando el jugador.
keyboard_check() devuelve 1 si la tecla está pulsada y 0 si no lo está.
Restamos los resultados de las teclas opuestas para determinar hacia dónde quiere moverse el jugador.
Si se pulsan dos teclas opuestas simultáneamente, sus valores se cancelan y el resultado es 0           */
var _move_x =
    (keyboard_check(ord("D")) || keyboard_check(vk_right))
    -
    (keyboard_check(ord("A")) || keyboard_check(vk_left));

var _move_y =
    (keyboard_check(ord("S")) || keyboard_check(vk_down))
    -
    (keyboard_check(ord("W")) || keyboard_check(vk_up));

/* Calculamos la magnitud de la intención de movimiento, es decir, la longitud total del vector 
formado por el movimiento horizontal y vertical, se usa el teorema de Pitágoras para calcularla.
Si el jugador se mueve en una sola dirección, la magnitud será 1.
Si se mueve en diagonal, la magnitud será aproximadamente 1.4142, porque está combinando 
el movimiento horizontal y vertical simultáneamente.
Si no se mueve, la magnitud será 0              */
var _magnitude = sqrt(
    _move_x * _move_x + _move_y * _move_y
);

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
if (_magnitude > 0) {
    _move_x /= _magnitude;
    _move_y /= _magnitude;
}

/* Calculamos cuántos píxeles debe desplazarse realmente el jugador en cada eje durante este Step.
Multiplicamos la dirección normalizada por move_speed, que representa la velocidad de movimiento del jugador.
Por ejemplo, si move_speed vale 2:
    Movimiento hacia la derecha:
    Desplazamiento X = 1 * 2 = 2
    Desplazamiento Y = 0 * 2 = 0

    Movimiento en diagonal hacia abajo y la derecha:
    Desplazamiento X = 0.7071 * 2 = 1.4142
    Desplazamiento Y = 0.7071 * 2 = 1.4142
En ambos casos, la distancia total recorrida será de 2 píxeles por Step  */
var _displacement_x = _move_x * move_speed;
var _displacement_y = _move_y * move_speed;

/*  Aplicamos el desplazamiento calculado a la posición actual del jugador dentro de la habitación.
Las variables x e y son variables propias de GameMaker que representan la posición de la instancia.
Utilizamos += para sumar el desplazamiento a la posición actual, en lugar de reemplazarla.
Como este código se ejecuta en el evento Step, el personaje seguirá desplazándose mientras el
jugador mantenga pulsadas las teclas             */
x += _displacement_x;
y += _displacement_y;

