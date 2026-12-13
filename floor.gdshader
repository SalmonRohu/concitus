shader_type spatial;
uniform sampler2D noise;
void vertex() {
	float height = texture(noise, VERTEX.xz / 30.0 + 1.0).x - 0.4;
	VERTEX.y += height;
}

void fragment() {
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
