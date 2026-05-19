shader_type particles;

uniform vec3 move_dir;
uniform sampler2D scale_curve:  repeat_disable;
uniform sampler2D speed_curve : hint_default_white;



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


void start() {
	// Called when a particle is spawned.
}

void process() {
	// Called every frame on existing particles (according to the Fixed FPS property).
	bool respawn = false;
	if (RESTART){
		respawn = true;
	}
	
	vec2 objective_dir = normalize(TRANSFORM[3].xz);
	
	
	VELOCITY.xz += move_dir.xz * DELTA;
	//VELOCITY += vec3(1,0,0) * DELTA;
	
	// make moton local to player
	
	if (respawn == true){


		VELOCITY = (vec3(0,1,0) ) * DELTA;

		TRANSFORM = EMISSION_TRANSFORM;
		//TRANSFORM = mat4( vec4(1,0,0,1), vec4(0,1,0,1), vec4(0,0,1,1), vec4(0,0,0,1) );
		//TRANSFORM = rotate_matrix_z(rotation) * TRANSFORM;

		
		//USERDATA1.y = distance_var;
		
		//VELOCITY += vec3(0,0,1);

	}



}
