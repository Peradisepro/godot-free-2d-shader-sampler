# Free 2D Shader Sampler for Godot 4

Four ready-to-use 2D shaders for Godot 4, free under the MIT license.

![Demo of all four shaders](screenshots/demo.gif)

| Shader | What it does |
|---|---|
| **Outline** | Colored outline around any sprite with transparency |
| **Hit Flash** | Flashes a sprite a solid color when it takes damage |
| **Circle Wipe** | Classic iris transition for scene changes |
| **Snow** | Three layers of drifting, swaying snowflakes. No textures needed |

Works with Forward+, Mobile and Compatibility renderers (Godot 4.3+).

## Install

- **Asset Library:** search for "Free 2D Shader Sampler" in the AssetLib tab and install.
- **Manually:** copy `addons/free_2d_shader_sampler/` into your project.

Open `demo/demo.tscn` to see all four in action.

## How to use

**Outline / Hit Flash (on a sprite)**
1. Select your Sprite2D, then in **Material** choose **New ShaderMaterial**.
2. Load `outline.gdshader` or `hit_flash.gdshader`.
3. Outline: set the color and width. Leave a few pixels of empty space around your sprite.
4. Hit Flash: on hit, set `flash_amount` to 1 and tween it back to 0:

```gdscript
var mat := $Sprite2D.material as ShaderMaterial
mat.set_shader_parameter("flash_amount", 1.0)
create_tween().tween_method(
	func(v): mat.set_shader_parameter("flash_amount", v), 1.0, 0.0, 0.2)
```

**Circle Wipe / Snow (full-screen overlays)**
1. Add a **CanvasLayer**, then a **ColorRect** inside it (Layout > Full Rect).
2. Give it a **New ShaderMaterial** and load `circle_wipe.gdshader` or `snow.gdshader`.
3. Set `rect_size` to the ColorRect's size (for example 1280 x 720).
4. Circle Wipe: tween `progress` from 0 to 1, change scenes, then tween it back to 0.

## Want more?

These come from two bigger packs, each with a demo scene and helper scripts:

- **[Retro Effects Shader Pack](https://peradisepro.itch.io/retro-effects-shader-pack)**: CRT, pixelate, dissolve, glow, palette swap, water ripple, outline, hit flash
- **[Weather & Transitions Shader Pack](https://peradisepro.itch.io/weather-transitions-shader-pack)**: rain, snow, fog, lightning, day/night, plus circle, diamond, blinds, clock and glitch transitions, and a one-line scene changer

## License

MIT. Use these in any project, commercial or not. See [LICENSE](LICENSE).
