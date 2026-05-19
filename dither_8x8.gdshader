shader_type canvas_item;

uniform vec4 bright_color : source_color;
uniform vec4 dark_color : source_color;
uniform vec4 debug_color : source_color;

uniform sampler2D bayer_texture : repeat_enable,filter_nearest;

uniform vec2 bayer_texture_size;


uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;






void fragment() {

	
	
	COLOR = textureLod(screen_texture, SCREEN_UV, 0.0);
	float darknes = COLOR.b;
	
	//float brightness_threshold = textureLod(bayer_texture, SCREEN_UV * ( (1.0/SCREEN_PIXEL_SIZE) / bayer_texture_size), 0.0).r;;
	float brightness_threshold = sampel_bayer(UV);
	
	float brightnes = (COLOR.r + COLOR.g)/2.0;
	
	if (brightnes > brightness_threshold) {
	COLOR = bright_color;
}
	else {
		COLOR = dark_color;
		
	}
	if (darknes > brightness_threshold) {
	COLOR = debug_color;
	}

	//COLOR.rgb = textureLod(bayer_texture, SCREEN_UV * ( screen_size / bayer_texture_size) , 0.0).rgb;
	
	
}





//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
