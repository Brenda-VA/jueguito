/// @description Conecta las entidades del escenario de pruebas.

// Obtener las instancias del escenario.
var _player = instance_find(obj_player, 0);
var _vaquita = instance_find(obj_vaquita, 0);

// Verificar que ambas existen.
if (!instance_exists(_player) ||
    !instance_exists(_vaquita)) {

    show_debug_message(
        "ERROR: Missing player or Vaquita in follow test room."
    );

    exit;
}

// Proporcionar el objetivo de seguimiento.
_vaquita.set_follow_target(_player);