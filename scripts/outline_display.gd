class_name OutlineDisplayRect extends ColorRect

static var inst: OutlineDisplayRect

@export var outline_resolution_scale := 1.0

func _enter_tree() -> void:
	inst = self

func _ready() -> void:
	get_sm().set_shader_parameter(&"outline_resolution_scale", outline_resolution_scale)

func set_texture(tex: Texture2D) -> void:
	get_sm().set_shader_parameter(&"outline_texture", tex)

func get_sm() -> ShaderMaterial:
	return material as ShaderMaterial
