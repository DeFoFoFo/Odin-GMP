package pi

import "core:c/libc"
import "../../gmp"

// Calculate pi using the Gregory-Leibniz formula, VERY SLOW

N_ITERATION :: #config(N_ITERATION, 1000)
FLOAT_PRECISION :: #config(FLOAT_PRECISION, 64)
#assert(FLOAT_PRECISION >= 64, "Minimum precision is 64 bits")

main :: proc() {
	tmpq, pi, term: gmp.Rational
	tmpi, den: gmp.Integer
	gmp.init(&den, &tmpi, nil)
	defer gmp.clear(&den, &tmpi, nil)
	gmp.set(&den, 1)

	gmp.init(&pi, &term, &tmpq, nil)
	defer gmp.clear(&pi, &term, &tmpq, nil)
	gmp.set(&term, 1)

	add := true
	for i in 0..<N_ITERATION {
		if add {
			gmp.add(&tmpq, pi, term)
		} else {
			gmp.sub(&tmpq, pi, term)
		}
		gmp.swap(&tmpq, &pi)

		gmp.add(&tmpi, den, 2)
		gmp.swap(&tmpi, &den)
		gmp.q_set_den(&term, den)

		add = !add
	}

	gmp.set(&term, 4)
	gmp.mul(&pi, pi, term)

	gmp.f_set_default_prec(FLOAT_PRECISION)
	num: gmp.Float // 64 bits default precisionx
	gmp.init(&num, pi)
	defer gmp.clear(&num)

	// Print up to 100 digits: probably not gonna happen in your time life ;)
	_ = gmp.f_out_str(libc.stdout, 10, 100, num)
	libc.printf(" (%u bits precision)\n", gmp.f_get_prec(num))
}
