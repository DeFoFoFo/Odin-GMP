package pi

import "../../gmp"
import "core:c/libc"

// Calculate pi using the Gregory-Leibniz formula, VERY SLOW

N_ITERATION :: #config(N_ITERATION, 10000)
FLOAT_PRECISION :: #config(FLOAT_PRECISION, 64)
#assert(FLOAT_PRECISION >= 64, "Minimum precision is 64 bits")

main :: proc() {
	pi, term: gmp.Rational
	gmp.init(&pi, &term, nil)
	defer gmp.clear(&pi, &term, nil)
	gmp.set(&term, 1)

	den: gmp.Integer
	gmp.init(&den, 1)
	defer gmp.clear(&den)


	add := true
	for i in 0 ..< N_ITERATION {
		if add {
			gmp.add(&pi, &pi, &term)
		} else {
			gmp.sub(&pi, &pi, &term)
		}

		gmp.add(&den, &den, 2)
		gmp.q_set_den(&term, &den)

		add = !add
	}

	gmp.set(&term, 4)
	gmp.mul(&pi, &pi, &term)

	gmp.f_set_default_prec(FLOAT_PRECISION)
	num: gmp.Float // 64 bits default precisionx
	gmp.init(&num, &pi)
	defer gmp.clear(&num)

	// Print up to 100 digits: probably not gonna happen in your time life ;)
	_ = gmp.f_out_str(libc.stdout, 10, 100, &num)
	libc.printf(" (%u bits precision)\n", gmp.f_get_prec(&num))
}
