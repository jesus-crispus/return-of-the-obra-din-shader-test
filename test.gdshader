shader_type canvas_item;

uniform vec4 bright_color : source_color;
uniform vec4 dark_color : source_color;

uniform sampler2D bayer_texture : repeat_enable,filter_linear;
uniform vec2 bayer_texture_size;


uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;

void fragment() {
    COLOR = textureLod(screen_texture, SCREEN_UV, 0.0);
	
	vec3 brightnes_vec = textureLod(bayer_texture, SCREEN_UV * ( (1.0/SCREEN_PIXEL_SIZE) / bayer_texture_size), 0.0).rgb;
	float brightness_threshold = (brightnes_vec.r + brightnes_vec.g + brightnes_vec.b);
	
	float brightnes = (COLOR.r + COLOR.g + COLOR.b);
	
	if (brightnes > brightness_threshold) {
	COLOR = bright_color;
}
	else {
		COLOR = dark_color;
		
	}
	

	//COLOR.rgb = textureLod(bayer_texture, SCREEN_UV * ( screen_size / bayer_texture_size) , 0.0).rgb;
	
	
}





//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
