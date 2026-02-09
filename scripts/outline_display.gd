class_name OutlineDisplayRect extends ColorRect

static var inst: OutlineDisplayRect

@export var outline_resolution_scale := 1.0

func _enter_tree() -> void:
	inst = self

func _ready() -> void:
	get_sm().set_shader_parameter(&"outline_resolution_scale", outline_resolution_scale)

func set_texture(is_second: bool, tex: Texture2D) -> void:
	if is_second:
		get_sm().set_shader_parameter(&"outline_texture_2", tex)
	else:
		get_sm().set_shader_parameter(&"outline_texture_1", tex)

func get_sm() -> ShaderMaterial:
	return material as ShaderMaterial
