shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;
//uniform sampler2D curve : repeat_disable, filter_nearest;
uniform float multiplier ;


void fragment() {
	
	COLOR = textureLod(screen_texture, SCREEN_UV, 0.0);
	
	COLOR.xyz = COLOR.xyz * multiplier;

	
}




// sudo pacman -S ollama  ollama-rocm
// ollama serve
// ollama run gemma4

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
