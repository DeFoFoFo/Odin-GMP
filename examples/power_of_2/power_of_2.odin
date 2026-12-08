package pow2

import "../../gmp"

CALCULATE_N_POW2 :: #config(CALCULATE_N, 1000000)

main :: proc() {
	num, result: gmp.Integer
	gmp.init(&num, 2)
	defer gmp.clear(&num)

	gmp.pow(&num, &num, CALCULATE_N_POW2)

	gmp.z_dump(&num)
}
