class_name OutlineCamera extends Camera3D

@export var viewport: SubViewport

func _ready() -> void:
	viewport.size = get_window().size / OutlineDisplayRect.inst.outline_resolution_scale
	RenderingServer.viewport_attach_camera(viewport.get_viewport_rid(), get_camera_rid())
	OutlineDisplayRect.inst.set_texture(viewport.get_texture())
