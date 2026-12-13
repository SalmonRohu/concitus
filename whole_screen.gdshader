shader_type spatial;
render_mode unshaded, fog_disabled;
uniform sampler2D SCREEN_TEXTURE: hint_screen_texture;
uniform bool invert = false;

void vertex() {
	POSITION = vec4(VERTEX.xy, 1.0, 1.0);
}


void fragment() {
	
	vec4 colour = texture(SCREEN_TEXTURE, SCREEN_UV);
	if (invert) {
		ALBEDO = vec3(1.0 - colour.rgb);
	} else {
		ALBEDO = colour.rgb;
	};
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
