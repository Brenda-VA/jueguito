/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 6F99A411
/// @DnDArgument : "expr" "walk_speed"
/// @DnDArgument : "var" "move_speed"
move_speed = walk_speed;

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 476A935C
/// @DnDArgument : "expr" "false"
/// @DnDArgument : "var" "is_running"
is_running = false;

/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
/// @DnDVersion : 1
/// @DnDHash : 1B1376AB
/// @DnDArgument : "key" "vk_control"
var l1B1376AB_0;l1B1376AB_0 = keyboard_check(vk_control);if (l1B1376AB_0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 77C2AED0
	/// @DnDInput : 2
	/// @DnDParent : 1B1376AB
	/// @DnDArgument : "expr" "run_speed"
	/// @DnDArgument : "expr_1" "true"
	/// @DnDArgument : "var" "move_speed"
	/// @DnDArgument : "var_1" "is_running"
	move_speed = run_speed;
	is_running = true;}

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 67EBE8D5
/// @DnDArgument : "var" "move_y"
move_y = 0;

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 65C03C90
/// @DnDArgument : "var" "move_x"
move_x = 0;

/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
/// @DnDVersion : 1
/// @DnDHash : 19C46847
/// @DnDArgument : "key" "ord("D")"
var l19C46847_0;l19C46847_0 = keyboard_check(ord("D"));if (l19C46847_0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 745F7992
	/// @DnDParent : 19C46847
	/// @DnDArgument : "expr" "1"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "move_x"
	move_x += 1;}

/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
/// @DnDVersion : 1
/// @DnDHash : 60C6924A
/// @DnDArgument : "key" "ord("A")"
var l60C6924A_0;l60C6924A_0 = keyboard_check(ord("A"));if (l60C6924A_0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 2AF423FB
	/// @DnDParent : 60C6924A
	/// @DnDArgument : "expr" "-1"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "move_x"
	move_x += -1;}

/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
/// @DnDVersion : 1
/// @DnDHash : 01FD06D7
/// @DnDArgument : "key" "ord("W")"
var l01FD06D7_0;l01FD06D7_0 = keyboard_check(ord("W"));if (l01FD06D7_0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 25D38A29
	/// @DnDParent : 01FD06D7
	/// @DnDArgument : "expr" "-1"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "move_y"
	move_y += -1;}

/// @DnDAction : YoYo Games.Mouse & Keyboard.If_Key_Down
/// @DnDVersion : 1
/// @DnDHash : 407FCCAB
/// @DnDArgument : "key" "ord("S")"
var l407FCCAB_0;l407FCCAB_0 = keyboard_check(ord("S"));if (l407FCCAB_0){	/// @DnDAction : YoYo Games.Common.Variable
	/// @DnDVersion : 1
	/// @DnDHash : 133D9172
	/// @DnDParent : 407FCCAB
	/// @DnDArgument : "expr" "1"
	/// @DnDArgument : "expr_relative" "1"
	/// @DnDArgument : "var" "move_y"
	move_y += 1;}

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 5280B973
/// @DnDArgument : "expr" "move_x * move_speed"
/// @DnDArgument : "expr_relative" "1"
/// @DnDArgument : "var" "x"
x += move_x * move_speed;

/// @DnDAction : YoYo Games.Common.Variable
/// @DnDVersion : 1
/// @DnDHash : 1C040FCD
/// @DnDArgument : "expr" "move_y * move_speed"
/// @DnDArgument : "expr_relative" "1"
/// @DnDArgument : "var" "y"
y += move_y * move_speed;