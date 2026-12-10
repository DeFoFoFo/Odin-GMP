package fibonacci

import "../../gmp"

CALCULATE_N_FIBONACCI :: #config(CALCULATE_N, 100000)
OWN_FIB :: #config(USE_OWN_FIB, true)

main :: proc() {
	result, num1, num2: gmp.Integer
	gmp.init(&num1, &num2, &result, nil)
	defer gmp.clear(&num1, &num2, &result, nil)

	when OWN_FIB { 	// Not very fast method of calculating but understandable
		gmp.set(&num1, 0)
		gmp.set(&num2, 1)

		for i in 0 ..< CALCULATE_N_FIBONACCI {
			gmp.add(&result, &num1, &num2)
			gmp.swap(&result, &num1)
			gmp.set(&num2, &result)
		}
	} else { 	// GMP's fibonacci function
		gmp.z_fib_ui(&result, CALCULATE_N_FIBONACCI)
	}

	gmp.z_dump(&result)
}
