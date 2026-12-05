package gmp

import "core:c"

// Integer helpers

z_init_set_f :: proc(rop: ^Integer, #by_ptr op: Float) {
	z_init(rop)
	z_set_f(rop, op)
}

z_init_set_q :: proc(rop: ^Integer, #by_ptr op: Rational) {
	z_init(rop)
	z_set_q(rop, op)
}
// Rational helpers

q_init_set :: proc(rop: ^Rational, #by_ptr op: Rational) {
	q_init(rop)
	q_set(rop, op)
}

q_init_set_d :: proc(rop: ^Rational, op: c.double) {
	q_init(rop)
	q_set_d(rop, op)
}

q_init_set_f :: proc(rop: ^Rational, #by_ptr op: Float) {
	q_init(rop)
	q_set_f(rop, op)
}

q_init_set_si :: proc(rop: ^Rational, num: c.long, den: c.ulong) {
	q_init(rop)
	q_set_si(rop, num, den)
}

q_init_set_str :: proc(rop: ^Rational, str: cstring, base: c.int = 10) -> c.int {
	q_init(rop)
	return q_set_str(rop, str, base)
}

q_init_set_ui :: proc(rop: ^Rational, num, den: c.ulong) {
	q_init(rop)
	q_set_ui(rop, num, den)
}

q_init_set_z :: proc(rop: ^Rational, #by_ptr op: Integer) {
	q_init(rop)
	q_set_z(rop, op)
}

// Float helpers

f_init_set_q :: proc(rop: ^Float, #by_ptr op: Rational) {
	f_init(rop)
	f_set_q(rop, op)
}

f_init_set_z :: proc(rop: ^Float, #by_ptr op: Integer) {
	f_init(rop)
	f_set_z(rop, op)
}
