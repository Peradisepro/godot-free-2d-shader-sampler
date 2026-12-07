extends Node2D
## Demo for the Free 2D Shader Sampler: shows all four shaders at once.
## Each effect lives in its own 640x360 cell.

const SHADERS := "res://addons/free_2d_shader_sampler/shaders/"
const CELL := Vector2(640, 360)
const BLIP := preload("res://demo/blip.svg")

var _outline: ShaderMaterial
var _flash: ShaderMaterial
var _wipe: ShaderMaterial
var _time := 0.0


func _ready() -> void:
	RenderingServer.set_default_clear_color(Color(0.07, 0.07, 0.11))
	_outline = _sprite_cell(0, "OUTLINE", "outline.gdshader", Color(0.12, 0.10, 0.18))
	_flash = _sprite_cell(1, "HIT FLASH", "hit_flash.gdshader", Color(0.16, 0.09, 0.10))
	_flash.set_shader_parameter("flash_color", Color(1, 0.35, 0.3))
	_wipe = _overlay_cell(2, "CIRCLE WIPE", "circle_wipe.gdshader", Color(0.10, 0.16, 0.14))
	_overlay_cell(3, "SNOW", "snow.gdshader", Color(0.08, 0.10, 0.20))


func _process(delta: float) -> void:
	_time += delta
	# Outline: gently pulse the width.
	_outline.set_shader_parameter("width", 3.0 + 1.5 * sin(_time * 2.0))
	# Hit flash: flash once a second, then fade out (in a game, do this with a Tween on hit).
	_flash.set_shader_parameter("flash_amount", clampf(1.0 - fmod(_time, 1.0) * 4.0, 0.0, 1.0))
	# Circle wipe: close, hold, open, hold (in a game, Tween `progress` around a scene change).
	var t := fmod(_time, 3.0) / 3.0
	var p := 0.0
	if t < 0.35:
		p = smoothstep(0.0, 0.35, t)
	elif t < 0.5:
		p = 1.0
	elif t < 0.85:
		p = 1.0 - smoothstep(0.5, 0.85, t)
	_wipe.set_shader_parameter("progress", p)


func _make_cell(index: int, title: String, bg_color: Color) -> Control:
	var cell := Control.new()
	cell.position = Vector2(index % 2, index / 2) * CELL
	cell.size = CELL
	cell.clip_contents = true
	add_child(cell)
	var bg := ColorRect.new()
	bg.color = bg_color
	bg.size = CELL - Vector2(8, 8)
	bg.position = Vector2(4, 4)
	cell.add_child(bg)
	var sprite := Sprite2D.new()
	sprite.texture = BLIP
	sprite.scale = Vector2(2, 2)
	sprite.position = CELL / 2.0 + Vector2(0, 10)
	cell.add_child(sprite)
	var label := Label.new()
	label.text = title
	label.position = Vector2(20, 14)
	label.add_theme_font_size_override("font_size", 22)
	cell.add_child(label)
	return cell


func _sprite_cell(index: int, title: String, shader: String, bg_color: Color) -> ShaderMaterial:
	var cell := _make_cell(index, title, bg_color)
	var mat := ShaderMaterial.new()
	mat.shader = load(SHADERS + shader)
	(cell.get_child(1) as Sprite2D).material = mat
	return mat


func _overlay_cell(index: int, title: String, shader: String, bg_color: Color) -> ShaderMaterial:
	var cell := _make_cell(index, title, bg_color)
	var overlay := ColorRect.new()
	overlay.position = Vector2(4, 4)
	overlay.size = CELL - Vector2(8, 8)
	var mat := ShaderMaterial.new()
	mat.shader = load(SHADERS + shader)
	mat.set_shader_parameter("rect_size", overlay.size)
	overlay.material = mat
	cell.add_child(overlay)
	cell.move_child(cell.get_child(2), -1)  # keep the title label on top
	return mat
