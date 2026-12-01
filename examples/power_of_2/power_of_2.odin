package pow2

import "core:fmt"
import "../../gmp"

CALCULATE_N_POW2 :: #config(CALCULATE_N, 1000000)

main :: proc() {
	num, result: gmp.Integer
	gmp.z_inits(&num, &result, nil)
	defer gmp.z_clears(&num, &result, nil)

	gmp.z_set_ui(&num, 2)
	gmp.z_pow_ui(&result, num, CALCULATE_N_POW2)

	size := gmp.z_sizeinbase(result, 10)
	fmt.println("Number of digits (may be off by 1):", size)
	container := make([]byte, size + 1)
	defer delete(container)

	fmt.println(gmp.z_get_str(cstring(raw_data(container)), 10, result))
}
