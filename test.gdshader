shader_type canvas_item;

uniform vec4 bright_color : source_color;
uniform vec4 dark_color : source_color;
uniform vec4 debug_color : source_color;

uniform sampler2D bayer_texture : repeat_enable,filter_nearest;
uniform sampler2D warp_curve:  repeat_disable;


uniform vec2 bayer_texture_size;
uniform vec2 noise_vec;
uniform vec2 player_position;

uniform float rotation_speed;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable,filter_linear;

vec2 rotate(vec2 vector,float rad){
	mat2 rotation_matrix = mat2(vec2(cos(rad), sin(rad)), vec2(-sin(rad), cos(rad)));
	
	return vector * rotation_matrix;
}


void fragment() {
	
	vec2 distance_to_center_vec;
	
	 distance_to_center_vec.x = distance(FRAGCOORD.x,player_position.x) * SCREEN_PIXEL_SIZE.x;
	 distance_to_center_vec.y = distance(FRAGCOORD.y,player_position.y) * SCREEN_PIXEL_SIZE.y;
	float distance_to_center ;
	float rotation = texture(warp_curve, vec2(clamp(distance_to_center,0,1),0)).r;
	//if (distance_to_center <0.5){
		//rotation = 0.0;
		//}
	
	vec2 base_uv = rotate(SCREEN_UV,rotation *rotation_speed);
	
	
	
    COLOR = textureLod(screen_texture, rotate(base_uv.xy, 0), 0.0);
	float darknes = COLOR.b;
	
	vec2 transformed_vec = noise_vec;
	
	float noise = fract(sin(dot(FRAGCOORD.xy ,transformed_vec)) *  TIME);
	float brightness_threshold = textureLod(bayer_texture, rotate(base_uv.xy, 0) * ( (1.0/SCREEN_PIXEL_SIZE) / bayer_texture_size), 0.0).r;
	
	float brightnes = (COLOR.r + COLOR.g)/2.0;
	float brightness_threshold2 = noise;
	brightness_threshold = (brightness_threshold * 0.7 + brightness_threshold2 * 0.3)/2.0;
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
