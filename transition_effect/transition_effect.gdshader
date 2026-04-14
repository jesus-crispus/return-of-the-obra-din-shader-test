shader_type canvas_item;




uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;
//uniform sampler2D curve : repeat_disable, filter_nearest;
uniform float transition_time;
uniform float transition_start_time;
uniform float reversed; // this shuld be 0 if reversed and 1 otherwise


void fragment() {
	COLOR = textureLod(screen_texture, SCREEN_UV, 0.0);
	if ( transition_start_time != 0.0) {
		float alpha = abs(TIME - transition_start_time) / transition_time;
		//clamp(alpha )
		COLOR.rgb = COLOR.rgb * (reversed - alpha); //abs seams good here
		if ( alpha > 1.0) {

		COLOR.r = 100.0; //abs seams good here
	}
	}
}


// sudo pacman -S ollama  ollama-rocm
// ollama serve
// ollama run gemma4

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
