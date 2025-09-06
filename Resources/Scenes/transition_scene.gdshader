shader_type canvas_item;
render_mode blend_mix, unshaded;

uniform sampler2D screen_tex_frg_7 : hint_screen_texture;
uniform float frame;



void fragment() {
// Input:6
	vec2 n_out6p0 = SCREEN_UV;


	vec4 n_out7p0;
// Texture2D:7
	n_out7p0 = texture(screen_tex_frg_7, n_out6p0);


// FloatParameter:35
	float n_out35p0 = frame;


// FloatOp:17
	float n_in17p1 = 0.30000;
	float n_out17p0 = n_out35p0 - n_in17p1;


// FloatOp:30
	float n_in30p1 = 0.25000;
	float n_out30p0 = n_out35p0 - n_in30p1;


// VectorCompose:9
	vec3 n_out9p0 = vec3(n_out17p0, n_out30p0, n_out35p0);


// ColorOp:8
	vec3 n_out8p0 = min(vec3(n_out7p0.xyz), n_out9p0);


// Output:0
	COLOR.rgb = max(vec3(.09, .067, .102), n_out8p0);


}