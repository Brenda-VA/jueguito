/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 34A81A4F
/// @DnDArgument : "expr" "walk_speed"
/// @DnDArgument : "var" "move_speed"
move_speed = walk_speed;

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 380AFAC0
/// @DnDArgument : "expr" "false"
/// @DnDArgument : "var" "is_running"
is_running = false;

/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
/// @DnDVersion : 1
/// @DnDHash : 1419F053
/// @DnDArgument : "key" "vk_shift"
var l1419F053_0;l1419F053_0 = keyboard_check(vk_shift);if (l1419F053_0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 06AC1BE6
	/// @DnDInput : 2
	/// @DnDParent : 1419F053
	/// @DnDArgument : "expr" "run_speed"
	/// @DnDArgument : "expr_1" "true"
	/// @DnDArgument : "var" "move_speed"
	/// @DnDArgument : "var_1" "is_running"
	move_speed = run_speed;
	is_running = true;}

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 70D0C249
/// @DnDArgument : "var" "move_y"
move_y = 0;

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 0E9F1EF0
/// @DnDArgument : "var" "move_x"
move_x = 0;

/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
/// @DnDVersion : 1
/// @DnDHash : 65262260
/// @DnDArgument : "key" "ord("D")"
var l65262260_0;l65262260_0 = keyboard_check(ord("D"));if (l65262260_0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 7675E988
	/// @DnDParent : 65262260
	/// @DnDArgument : "expr" "1"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "move_x"
	move_x += 1;}

/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
/// @DnDVersion : 1
/// @DnDHash : 523B4418
/// @DnDArgument : "key" "ord("A")"
var l523B4418_0;l523B4418_0 = keyboard_check(ord("A"));if (l523B4418_0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 4F84CF53
	/// @DnDParent : 523B4418
	/// @DnDArgument : "expr" "-1"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "move_x"
	move_x += -1;}

/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
/// @DnDVersion : 1
/// @DnDHash : 282FA465
/// @DnDArgument : "key" "ord("W")"
var l282FA465_0;l282FA465_0 = keyboard_check(ord("W"));if (l282FA465_0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 2A5A5E0D
	/// @DnDParent : 282FA465
	/// @DnDArgument : "expr" "-1"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "move_y"
	move_y += -1;}

/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
/// @DnDVersion : 1
/// @DnDHash : 5DD19BA1
/// @DnDArgument : "key" "ord("S")"
var l5DD19BA1_0;l5DD19BA1_0 = keyboard_check(ord("S"));if (l5DD19BA1_0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 3848087A
	/// @DnDParent : 5DD19BA1
	/// @DnDArgument : "expr" "1"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "move_y"
	move_y += 1;}

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 0CE4E073
/// @DnDArgument : "expr" "move_x * move_speed"
/// @DnDArgument : "expr_relative" "1"
/// @DnDArgument : "var" "x"
x += move_x * move_speed;

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 0F8CEC76
/// @DnDArgument : "expr" "move_y * move_speed"
/// @DnDArgument : "expr_relative" "1"
/// @DnDArgument : "var" "y"
y += move_y * move_speed;