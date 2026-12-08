package gmp

init_int :: proc {
	z_init,
	// z_init2, // Messes up inference
	z_inits,
	z_init_set,
	z_init_set_d,
	z_init_set_f,
	z_init_set_q,
	z_init_set_si,
	z_init_set_str,
	// z_init_set_ui, // Messes up inference
}

init_rational :: proc {
	q_init,
	q_inits,
	q_init_set,
	q_init_set_d,
	q_init_set_f,
	q_init_set_si,
	q_init_set_str,
	// q_init_set_ui, // Messes up inference
	q_init_set_z,
}

init_float :: proc {
	f_init,
	// f_init2, // Messes up inference
	f_inits,
	f_init_set,
	f_init_set_d,
	f_init_set_q,
	f_init_set_si,
	f_init_set_str,
	// f_init_set_ui, // Messes up inference
	f_init_set_z,
}

init :: proc {
	z_init,
	// z_init2, // Messes up inference
	z_inits,
	z_init_set,
	z_init_set_d,
	z_init_set_si,
	z_init_set_str,
	// z_init_set_ui, // Messes up inference
	q_init,
	q_inits,
	q_init_set,
	q_init_set_d,
	q_init_set_f,
	q_init_set_si,
	q_init_set_str,
	// q_init_set_ui, // Messes up inference
	q_init_set_z,
	f_init,
	// f_init2, // Messes up inference
	f_inits,
	f_init_set,
	f_init_set_d,
	f_init_set_q,
	f_init_set_si,
	f_init_set_str,
	// f_init_set_ui, // Messes up inference
	f_init_set_z,
}

clear_int :: proc {
	z_clear,
	z_clears,
}

clear_rational :: proc {
	q_clear,
	q_clears,
}

clear_float :: proc {
	f_clear,
	f_clears,
}

clear :: proc {
	z_clear,
	z_clears,
	q_clear,
	q_clears,
	f_clear,
	f_clears,
}

set_int :: proc {
	z_set,
	z_set_d,
	z_set_f,
	z_set_q,
	z_set_si,
	z_set_str,
	// z_set_ui, // Messes up inference
}

set_rational :: proc {
	q_set,
	q_set_d,
	q_set_f,
	q_set_si,
	q_set_str,
	// q_set_ui, // Messes up inference
	q_set_z,
}

set_float :: proc {
	f_set,
	f_set_d,
	f_set_q,
	f_set_si,
	f_set_str,
	// f_set_ui, // Messes up inference
	f_set_z,
}

set :: proc {
	z_set,
	z_set_d,
	z_set_f,
	z_set_q,
	z_set_si,
	z_set_str,
	// z_set_ui, // Messes up inference
	q_set,
	q_set_d,
	q_set_f,
	q_set_si,
	q_set_str,
	// q_set_ui, // Messes up inference
	q_set_z,
	f_set,
	f_set_d,
	f_set_q,
	f_set_si,
	f_set_str,
	// f_set_ui, // Messes up inference
	f_set_z,
}

integer :: proc {
	integer_from_int,
	integer_from_float,
	integer_from_str,
	integer_from_Float,
	integer_from_Rational,
}

rational :: proc {
	rational_from_ints,
	rational_from_float,
	rational_from_str,
	rational_from_Float,
	rational_from_Integer,
}

float :: proc {
	float_from_int,
	float_from_float,
	float_from_str,
	float_from_Rational,
	float_from_Integer,
}

abs :: proc {
	z_abs,
	q_abs,
	f_abs,
}

add :: proc {
	z_add,
	z_add_ui,
	q_add,
	f_add,
	f_add_ui,
}

sub :: proc {
	z_sub,
	z_sub_ui,
	z_ui_sub,
	q_sub,
	f_sub,
	f_sub_ui,
	f_ui_sub,
}

mul :: proc {
	z_mul,
	z_mul_si,
	// z_mul_ui, // Messes up inference
	q_mul,
	f_mul,
	f_mul_ui,
}

mul_2exp :: proc {
	z_mul_2exp,
	q_mul_2exp,
	f_mul_2exp,
}

div :: proc {
	z_fdiv_q,
	z_fdiv_q_ui,
	q_div,
	f_div,
	f_div_ui,
	f_ui_div,
}

div_2exp :: proc {
	z_fdiv_q_2exp,
	q_div_2exp,
	f_div_2exp,
}

mod :: proc {
	z_mod,
	z_mod_ui,
}

pow :: proc {
	z_pow_ui,
	z_ui_pow_ui,
	f_pow_ui,
}

sqrt :: proc {
	z_sqrt,
	f_sqrt,
	f_sqrt_ui,
}

sgn :: proc {
	z_sgn,
	q_sgn,
	f_sgn,
}

cmp_int :: proc {
	z_cmp,
	z_cmp_d,
	z_cmp_si,
	// z_cmp_ui, // Messes up inference
}

cmp_rational :: proc {
	q_cmp,
	q_cmp_si,
	// q_cmp_ui, // Messes up inference
	q_cmp_z,
}

cmp_float :: proc {
	f_cmp,
	f_cmp_d,
	f_cmp_si,
	// f_cmp_ui, // Messes up inference
	f_cmp_z,
}

cmp :: proc {
	z_cmp,
	z_cmp_d,
	z_cmp_si,
	// z_cmp_ui, // Messes up inference
	q_cmp,
	q_cmp_si,
	// q_cmp_ui, // Messes up inference
	q_cmp_z,
	f_cmp,
	f_cmp_d,
	f_cmp_si,
	// f_cmp_ui, // Messes up inference
	f_cmp_z,
}

neg :: proc {
	z_neg,
	q_neg,
	f_neg,
}

swap :: proc {
	z_swap,
	q_swap,
	f_swap,
}

get_d :: proc {
	z_get_d,
	q_get_d,
	f_get_d,
}

get_d_2exp :: proc {
	z_get_d_2exp,
	f_get_d_2exp,
}

get_si :: proc {
	z_get_si,
	f_get_si,
}

get_ui :: proc {
	z_get_ui,
	f_get_ui,
}

get_str :: proc {
	z_get_str,
	q_get_str,
	f_get_str,
}
