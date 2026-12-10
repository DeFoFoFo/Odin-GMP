package gmp

import "core:c"
import "core:strings"

// Integer helpers

z_init_set_f :: proc(rop: ^Integer, op: ^Float) {
	z_init(rop)
	z_set_f(rop, op)
}

z_init_set_q :: proc(rop: ^Integer, op: ^Rational) {
	z_init(rop)
	z_set_q(rop, op)
}

integer_from_float :: proc(num: c.double) -> Integer {
	ret: Integer
	init_int(&ret, num)
	return ret
}

integer_from_Float :: proc(num: ^Float) -> Integer {
	ret: Integer
	init_int(&ret, num)
	return ret
}

integer_from_int :: proc(#any_int num: c.long) -> Integer {
	ret: Integer
	init_int(&ret, num)
	return ret
}

integer_from_Rational :: proc(num: ^Rational) -> Integer {
	ret: Integer
	init_int(&ret, num)
	return ret
}

integer_from_str :: proc(str: string, base: c.int = 10) -> (Integer, bool) #optional_ok {
	ret: Integer
	ok := init_int(&ret, strings.unsafe_string_to_cstring(str), base)
	if ok == 0 {
		return ret, true
	} else {
		return ret, false
	}
}

// Rational helpers

q_init_set :: proc(rop: ^Rational, op: ^Rational) {
	q_init(rop)
	q_set(rop, op)
}

q_init_set_d :: proc(rop: ^Rational, op: c.double) {
	q_init(rop)
	q_set_d(rop, op)
}

q_init_set_f :: proc(rop: ^Rational, op: ^Float) {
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

q_init_set_z :: proc(rop: ^Rational, op: ^Integer) {
	q_init(rop)
	q_set_z(rop, op)
}

rational_from_float :: proc(num: c.double) -> Rational {
	ret: Rational
	init_rational(&ret, num)
	return ret
}

rational_from_Float :: proc(num: ^Float) -> Rational {
	ret: Rational
	init_rational(&ret, num)
	return ret
}

rational_from_Integer :: proc(num: ^Integer) -> Rational {
	ret: Rational
	init_rational(&ret, num)
	return ret
}

rational_from_ints :: proc(#any_int num: c.long, #any_int den: c.ulong) -> Rational {
	ret: Rational
	init_rational(&ret, num, den)
	return ret
}

rational_from_str :: proc(str: string, base: c.int = 10) -> (Rational, bool) #optional_ok {
	ret: Rational
	ok := init_rational(&ret, strings.unsafe_string_to_cstring(str), base)
	if ok == 0 {
		return ret, true
	} else {
		return ret, false
	}
}

// Float helpers

f_init_set_q :: proc(rop: ^Float, op: ^Rational) {
	f_init(rop)
	f_set_q(rop, op)
}

f_init_set_z :: proc(rop: ^Float, op: ^Integer) {
	f_init(rop)
	f_set_z(rop, op)
}

float_from_float :: proc(num: c.double) -> Float {
	ret: Float
	init_float(&ret, num)
	return ret
}

float_from_Rational :: proc(num: ^Rational) -> Float {
	ret: Float
	init_float(&ret, num)
	return ret
}

float_from_int :: proc(#any_int num: c.long) -> Float {
	ret: Float
	init_float(&ret, num)
	return ret
}

float_from_Integer :: proc(num: ^Integer) -> Float {
	ret: Float
	init_float(&ret, num)
	return ret
}

float_from_str :: proc(str: string, base: c.int = 10) -> (Float, bool) #optional_ok {
	ret: Float
	ok := init_float(&ret, strings.unsafe_string_to_cstring(str), base)
	if ok == 0 {
		return ret, true
	} else {
		return ret, false
	}
}
