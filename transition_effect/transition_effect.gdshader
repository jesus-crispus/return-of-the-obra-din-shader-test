shader_type canvas_item;

//
//global uniform float sync_time;
//
//uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;
////uniform sampler2D curve : repeat_disable, filter_nearest;
//uniform float transition_time;
//uniform float transition_start_time;
//uniform float reversed; // this shuld be 0 if reversed and 1 otherwise
//uniform float offset_time;
//
//void fragment() {
	//
	//COLOR = textureLod(screen_texture, SCREEN_UV, 0.0);
	//if ( transition_start_time != 0.0) {
		//float alpha = abs(sync_time - transition_start_time + offset_time) / transition_time;
		////clamp(alpha )
		//COLOR.rgb = COLOR.rgb * abs(reversed - alpha); //abs seams good here
//
	//}
	//if (transition_start_time+offset_time > sync_time) {
		//if (reversed == 1.0) {
			//COLOR.rgb = vec3(0,0,0);
		//}
//
		//}
//}
//



// sudo pacman -S ollama  ollama-rocm
// ollama serve
// ollama run gemma4

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
