package gmp

import "core:c"

Limb :: distinct uint
Limb_Signed :: distinct int
Bit_Count :: c.ulong

Integer :: struct {
	_alloc: c.int,
	_size: c.int,
	_limbs: [^]Limb,
}

Float :: struct {
	_max_prec: c.int,
	_size: c.int,
	_exp: c.long,
	_limbs: [^]Limb,
}

Rational :: struct {
	_numerator: Integer,
	_denominator: Integer,
}

Random_Algorithm :: enum c.int {
	RAND_ALG_DEFAULT = 0,
	RAND_ALG_LC = RAND_ALG_DEFAULT, // Linear congruential
}

Random_State :: struct {
	_seed: Integer,
	_algorithm: Random_Algorithm,
	_alg_data: struct #raw_union {
		_lc: rawptr, // Pointer to function pointers
	}
}

Is_Prime :: enum {
	NON_PRIME = 0,
	PROBABLY_PRIME = 1,
	PRIME = 2,
}
