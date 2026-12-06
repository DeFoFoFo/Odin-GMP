package random

import "core:fmt"
import "core:time"
import "../../gmp"


main :: proc() {
	rand_state: gmp.Random_State
	gmp.randinit_default(&rand_state)
	defer gmp.randclear(&rand_state)

	fmt.println(rand_state)

	gmp.randseed_ui(&rand_state, transmute(u64)time.time_to_unix_nano(time.now()))

	num: gmp.Integer
	gmp.z_urandomb(&num, &rand_state, 128)

	gmp.z_dump(num)
}
