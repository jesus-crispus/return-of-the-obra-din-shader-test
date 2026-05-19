shader_type spatial;
uniform sampler2D curve:  repeat_disable;
void vertex() {
	// Called for every vertex the material is visible on.
	float grow_amount = 1.0 + 0.1 * abs(sin( TIME));
	
	
	VERTEX.xz = VERTEX.xz * texture(curve,vec2((1.0 +  VERTEX.y) /2.0 ,0.0)).x * grow_amount;
	//VERTEX.y =  grow_amount * distance(VERTEX.y,-1.0);
	VERTEX.y = (1.0 + 0.3 * abs(sin(length(VERTEX.xz) + TIME *7.0)))  * distance(VERTEX.y,-1.0);
	VERTEX.y -= 1.0;
}

void fragment() {
	// Called for every pixel the material is visible on.
	ALBEDO = vec3(0,0,1);
	EMISSION = vec3(0,0,18);
	
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
