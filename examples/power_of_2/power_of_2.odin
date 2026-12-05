package pow2

import "../../gmp"

CALCULATE_N_POW2 :: #config(CALCULATE_N, 1000000)

main :: proc() {
	num, result: gmp.Integer
	gmp.init(&num, &result, nil)
	defer gmp.clear(&num, &result, nil)

	gmp.set(&num, 2)
	gmp.pow(&result, num, CALCULATE_N_POW2)

	gmp.z_dump(result)
}
