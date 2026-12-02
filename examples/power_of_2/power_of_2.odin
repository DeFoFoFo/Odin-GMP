package pow2

import "../../gmp"

CALCULATE_N_POW2 :: #config(CALCULATE_N, 1000000)

main :: proc() {
	num, result: gmp.Integer
	gmp.z_inits(&num, &result, nil)
	defer gmp.z_clears(&num, &result, nil)

	gmp.z_set_ui(&num, 2)
	gmp.z_pow_ui(&result, num, CALCULATE_N_POW2)

	gmp.z_dump(result)
}
