shader_type particles;

uniform sampler2D move_speed_curve_xz:  repeat_disable;
uniform sampler2D move_speed_curve_y:  repeat_disable;

uniform vec3 move_dir;
uniform sampler2D scale_curve:  repeat_disable;
uniform sampler2D speed_curve : hint_default_white;

uniform float start_spred_radius : hint_range(0, 0.05);
uniform float dampening;

uint hash( uint x ) {
    x += ( x << 10u );
    x ^= ( x >>  6u );
    x += ( x <<  3u );
    x ^= ( x >> 11u );
    x += ( x << 15u );
    return x;
}

uint hash2( uvec3 v ) { return hash( v.x ^ hash(v.y) ^ hash(v.z)             ); }

float floatConstruct( uint m ) {
    const uint ieeeMantissa = 0x007FFFFFu; // binary32 mantissa bitmask
    const uint ieeeOne      = 0x3F800000u; // 1.0 in IEEE binary32

    m &= ieeeMantissa;                     // Keep only mantissa bits (fractional part)
    m |= ieeeOne;                          // Add fractional part to 1.0

    float  f = uintBitsToFloat( m );       // Range [1:2]
    return f - 1.0;                        // Range [0:1]
}

float random( uvec3  v ) { return floatConstruct(hash2((v))); }

float range( vec3 v){return v.x * (v.z - v.y) + v.y;}

vec2 rotate(vec2 vector,float rad){
	mat2 rotation_matrix = mat2(vec2(cos(rad), sin(rad)), vec2(-sin(rad), cos(rad)));
	
	return vector * rotation_matrix;
}

void start() {
	// Called when a particle is spawned.
}




void process() {
	// Called every frame on existing particles (according to the Fixed FPS property).
	bool respawn = false;
	if (RESTART){
		respawn = true;
	}
	
		if (respawn == true){
		VELOCITY = (vec3(0,1,0) ) * DELTA;
		TRANSFORM = EMISSION_TRANSFORM;
		CUSTOM.x = 0.0;
		float radian = range(vec3(random( uvec3(RANDOM_SEED,floatBitsToUint(TIME),NUMBER) ),0,TAU));
		
		vec2 random_offset = rotate(vec2(start_spred_radius, 0), radian);
		
		TRANSFORM += mat4(vec4(1,0,0,0),vec4(0,1,0,0),vec4(0,0,1,0),vec4(random_offset.x,0,random_offset.y,0));
	}
	
	
	CUSTOM.x += min(1.0, CUSTOM.x + DELTA / LIFETIME);
	float life_time_variable = CUSTOM.x;
	
	float scale = texture(scale_curve, vec2(life_time_variable ,0.0)).x;
	TRANSFORM = mat4(vec4(scale,0,0,0),vec4(0,scale,0,0),vec4(0,0,scale,0),TRANSFORM[3]);
	
	//life_time_variable = life_time_variable;
	
	vec2 objective_dir = normalize(TRANSFORM[3].xz);
	
	VELOCITY *= 1.0 - dampening * DELTA;
	
	VELOCITY.xz += (normalize(move_dir.xz) * texture(move_speed_curve_xz,vec2(CUSTOM.x ,0.0)).x ) * DELTA;
	VELOCITY.y += texture(move_speed_curve_y, vec2(life_time_variable ,0.0)).x * DELTA;
	
	
	

	//VELOCITY += vec3(1,0,0) * DELTA;
	
	// make moton local to player
	




}
