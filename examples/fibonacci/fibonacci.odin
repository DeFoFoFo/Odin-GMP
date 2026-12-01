package fibonacci

import "core:fmt"
import "../../gmp"

CALCULATE_N_FIBONACCI :: #config(CALCULATE_N, 100000)
OWN_FIB :: #config(USE_OWN_FIB, true)

main :: proc() {
	result, num1, num2: gmp.Integer
	gmp.z_inits(&num1, &num2, &result, nil)
	defer gmp.z_clears(&num1, &num2, &result, nil)

	when OWN_FIB { // Not very fast method of calculating but understandable
		gmp.z_set_ui(&num1, 0)
		gmp.z_set_ui(&num2, 1)

		for i in 0..<CALCULATE_N_FIBONACCI {
			gmp.z_add(&result, num1, num2)
			gmp.z_swap(&result, &num1)
			gmp.z_set(&num2, result)
		}
	} else { // GMP's fibonacci function
		gmp.z_fib_ui(&result, CALCULATE_N_FIBONACCI)
	}

	size := gmp.z_sizeinbase(result, 10)
	fmt.println("Number of digits (may be off by 1):", size)
	container := make([]byte, size + 1)
	defer delete(container)

	fmt.println(gmp.z_get_str(cstring(raw_data(container)), 10, result))
}
