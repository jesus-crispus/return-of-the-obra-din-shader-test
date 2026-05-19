shader_type spatial;



uniform vec4 bright_color : source_color;
uniform vec4 dark_color : source_color;

uniform float bright_emission_strengh;
uniform float dark_emission_strengh;

uniform float y_position_start;
varying vec3 loacal_position;

uniform float filed_top_y;
uniform float filed_bottom_y;

uniform float head_bob;
uniform float head_bob_strengh : hint_range(0, 0.1);

uniform float filed_amount : hint_range(0, 1);

uniform float sine_wave_magnitude : hint_range(0, 0.015);
uniform float sine_wave_speed ;
uniform float sine_wave_lengh ;


void vertex() {
	// Called for every vertex the material is visible on.
	loacal_position = VERTEX + vec3(0,head_bob * head_bob_strengh,0);
	
}

void fragment() {
	// Called for every pixel the material is visible on.
	
	
	float cutof_value = filed_bottom_y * (1.0 - filed_amount) + (filed_top_y * filed_amount);
	float sine_wave = sin(sine_wave_speed * TIME + loacal_position.x * sine_wave_lengh) * sine_wave_magnitude;
	
	
	if( loacal_position.y < cutof_value + sine_wave){
		ALBEDO = bright_color.rgb;
		EMISSION = bright_color.rgb * bright_emission_strengh;
		
	}
	else{
		ALBEDO = dark_color.rgb;
		EMISSION = dark_color.rgb * dark_emission_strengh;
	}
	
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
