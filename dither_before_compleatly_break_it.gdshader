shader_type canvas_item;

uniform vec4 bright_color : source_color;
uniform vec4 dark_color : source_color;
uniform vec4 debug_color : source_color;

uniform sampler2D bayer_texture : repeat_enable,filter_nearest;

uniform sampler2D warp_curve:  repeat_disable;

uniform vec2 bayer_texture_size;
uniform vec2 noise_vec_R;
uniform vec2 noise_vec_G;
uniform vec2 player_position;

uniform float rotation_speed;
uniform float brightness_threshold_weight;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable,filter_linear;


vec2 rotate(vec2 vector,float rad){
	mat2 rotation_matrix = mat2(vec2(cos(rad), sin(rad)), vec2(-sin(rad), cos(rad)));
	
	return vector * rotation_matrix;
}
mat2 scale(vec2 scale){
	mat2 scale_matrix = mat2(vec2(scale.x, 0), vec2(0, scale.y));
	return scale_matrix;
}



void fragment() {
	
	vec2 centerd_uv = SCREEN_UV - vec2( 0.5, 0.5) ;
	float rotation_weight = texture(warp_curve,vec2( 0.5 -  length( centerd_uv),0.0)).x;
	
	vec2 rotated_uv = rotate(centerd_uv, rotation_speed * rotation_weight)  + vec2( 0.5, 0.5) ;
	
	COLOR = textureLod( screen_texture, rotated_uv , 0.0);
	
	
	
	float darknes = COLOR.b;
	
	
	
	float brightnes;
	float brightness_threshold;
	// red color effect
	if (COLOR.r >= COLOR.g) {
		float noise = fract(sin(dot(FRAGCOORD.xy ,noise_vec_R)) *  TIME);
		brightness_threshold = textureLod(bayer_texture, rotated_uv * ( (1.0/SCREEN_PIXEL_SIZE) / bayer_texture_size), 0.0).r;
		brightnes = COLOR.r;
		brightness_threshold = (brightness_threshold * 0.7 + noise * 0.3) * brightness_threshold_weight;
		COLOR.rgb = vec3(1,0,0);
		}
	// green color effect
	else {
		float noise = fract(sin(dot(FRAGCOORD.xy ,noise_vec_G)) *  TIME);
		brightness_threshold = textureLod(bayer_texture, rotated_uv * ( (1.0/SCREEN_PIXEL_SIZE) / bayer_texture_size), 0.0).r;
		brightnes = COLOR.g;
		brightness_threshold = (brightness_threshold * 0.7 + noise * 0.3) * brightness_threshold_weight;
		
		}
	//COLOR.w = 0.5;
	if (brightnes > brightness_threshold) {
		COLOR = bright_color;
	}
	else {
		COLOR = dark_color;
		
	}
	if (darknes > brightness_threshold) {
	COLOR.rgb = debug_color.rgb;
	}
	//COLOR.rgb = bright_color.rgb * brightness_threshold;
	////COLOR.rgb = textureLod(bayer_texture, SCREEN_UV * ( screen_size / bayer_texture_size) , 0.0).rgb;
	//
	
}





//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
