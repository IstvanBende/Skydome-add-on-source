extends SceneTree
## Bakes the sky's two cloud noise textures (Skydome's default generator
## settings) to PNGs, so the game loads them instead of generating them at
## start-up. Run: godot --headless --path . -s res://tools/bake_clouds.gd
const SKY := preload("res://addons/gnd_skydome/SkydomeSky.gd")
func _init() -> void:
	for pair in [[10, 1.0], [100, 0.8]]:
		var tex := NoiseTexture2D.new()
		tex.seamless = true
		var noise := FastNoiseLite.new()
		noise.seed = pair[0]
		noise.frequency = pair[1] * 0.01
		tex.noise = noise
		await tex.changed
		var img := tex.get_image()
		var path: String = SKY.baked_cloud_path(pair[0], pair[1])
		img.save_png(path)
		print(path, " ", img.get_size(), " ", img.get_format())
	quit(0)
