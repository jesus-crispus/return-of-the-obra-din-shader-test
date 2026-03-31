shader_type canvas_item;




uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;
uniform float transition_time;
uniform float transition_start_time;
uniform bool reverse;


void fragment() {
	COLOR = textureLod(screen_texture, SCREEN_UV, 0.0);
	
	
	
}





//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
