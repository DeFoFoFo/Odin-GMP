// bindings for [[ GMP; https://gmplib.org]]
package gmp

import "core:c"
import "core:c/libc"

USE_SYSTEM_GMP :: #config(USE_SYSTEM_GMP, false)

when USE_SYSTEM_GMP {
	@(private) LIB_PATH :: "system:gmp"
} else {
	when ODIN_OS == .Windows {
		@(private) LIB_EXT :: ".lib"
	} else {
		@(private) LIB_EXT :: ".a"
	}

	@(private) LIB_PATH :: "lib/libgmp_" + ODIN_OS_STRING + "_" + ODIN_ARCH_STRING + LIB_EXT

	when !#exists(LIB_PATH) {
		#panic("Could not find the compiled gmp library at \"" + #directory + LIB_PATH + "\", it can be compiled by running `\"" + #directory + "build_gmp.sh\"`")
	}
}

foreign import lib { LIB_PATH }

// Integer functions
@(default_calling_convention="c", link_prefix="__gmp", require_results)
foreign lib {
	// Change the space for num to num_limbs
	//
	// NOTE: z_realloc2 is prefered
	z_realloc :: proc(num: ^Integer, num_limbs: c.long) -> rawptr ---
	// Set rop to abs(op)
	z_abs :: proc(rop: ^Integer, #by_ptr op: Integer) ---
	// Set rop to op1 + op2
	z_add :: proc(rop: ^Integer, #by_ptr op1, op2: Integer) ---
	// Set rop to op1 + op2
	z_add_ui :: proc(rop: ^Integer, #by_ptr op1: Integer, op2: c.ulong) ---
	// Set rop to rop + op1 * op2
	z_addmul :: proc(rop: ^Integer, #by_ptr op1, op2: Integer) ---
	// Set rop to rop + op1 * op2
	z_addmul_ui :: proc(rop: ^Integer, #by_ptr op1: Integer, op2: c.ulong) ---
	// Set rop to op1 AND op2
	z_and :: proc(rop: ^Integer, #by_ptr op1, op2: Integer) ---
	@(deprecated="Obsolete, do not use")
	z_array_init :: proc(num_array: [^]Integer, array_size: c.long, fixed_num_bits: c.long) ---
	// Set rop to the binomial coefficient n over k
	//
	// NOTE: negative values of n are supported
	z_bin_ui :: proc(rop: ^Integer, #by_ptr n: Integer, k: c.ulong) ---
	// Set rop to the binomial coefficient n over l
	z_bin_uiui :: proc(rop: ^Integer, n, k: c.ulong) ---
	// Divide returning the quotient ceiled
	z_cdiv_q :: proc(quotient: ^Integer, #by_ptr numerator, divisor: Integer) ---
	// Divide numerator by 2 ^ bits returning the quotient ceiled
	z_cdiv_q_2exp :: proc(quotient: ^Integer, #by_ptr numerator: Integer, bits: Bit_Count) ---
	// Divide returning the quotient ceiled
	z_cdiv_q_ui :: proc(quotient: ^Integer, #by_ptr numerator: Integer, divisor: c.ulong) -> c.ulong ---
	// Divide returning the quotient and remainder ceiled
	z_cdiv_qr :: proc(quotient, remainder: ^Integer, #by_ptr numerator, divisor: Integer) ---
	// Divide returning the quotient and remainder ceiled
	z_cdiv_qr_ui :: proc(quotient, remainder: ^Integer, #by_ptr numerator: Integer, divisor: c.ulong) -> c.ulong ---
	// Divide returning the remainder ceiled
	z_cdiv_r :: proc(remainder: ^Integer, #by_ptr numerator, divisor: Integer) ---
	// Divide numerator by 2 ^ bits returning the remainder ceiled
	z_cdiv_r_2exp :: proc(remainder: ^Integer, #by_ptr numerator: Integer, bits: Bit_Count) ---
	// Divide returning the remainder ceiled
	z_cdiv_r_ui :: proc(remainder: ^Integer, #by_ptr numerator: Integer, divisor: c.ulong) -> c.ulong ---
	// Divide returning the remainder ceiled
	z_cdiv_ui :: proc(numerator: ^Integer, divisor: c.ulong) -> c.ulong ---
	// Free the integer
	z_clear :: proc(num: ^Integer) ---
	// Free the integers, you need to pass an Integer nil pointer yourself at the end
	z_clears :: proc(num: ^Integer, #c_vararg args: ..^Integer) ---
	// Clear bit at bit_index
	z_clrbit :: proc(num: ^Integer, bit_index: c.ulong) ---
	// Returns a positive if op1 > op2, 0 if op1 = op2, a negative if op1 < op2
	z_cmp :: proc(#by_ptr op1, op2: Integer) -> c.int ---
	// Returns a positive if op1 > op2, 0 if op1 = op2, a negative if op1 < op2
	//
	// WARNING: undefined if op2 is NaN
	z_cmp_d :: proc(#by_ptr op1: Integer, op2: c.double) -> c.int ---
	// Returns a positive if op1 > op2, 0 if op1 = op2, a negative if op1 < op2
	z_cmp_si :: proc(#by_ptr op1: Integer, op2: c.long) -> c.int ---
	// Returns a positive if op1 > op2, 0 if op1 = op2, a negative if op1 < op2
	z_cmp_ui :: proc(#by_ptr op1: Integer, op2: c.ulong) -> c.int ---
	// Returns a positive if abs(op1) > abs(op2), 0 if abs(op1) = abs(op2), a negative if abs(op1) < abs(op2)
	z_cmp_abs :: proc(#by_ptr op1, op2: Integer) -> c.int ---
	// Returns a positive if abs(op1) > abs(op2), 0 if abs(op1) = abs(op2), a negative if abs(op1) < abs(op2)
	//
	// WARNING: undefined if op2 is NaN
	z_cmp_abs_d :: proc(#by_ptr op1: Integer, op2: c.double) -> c.int ---
	// Returns a positive if abs(op1) > abs(op2), 0 if abs(op1) = abs(op2), a negative if abs(op1) < abs(op2)
	z_cmp_abs_si :: proc(#by_ptr op1: Integer, op2: c.long) -> c.int ---
	// Returns a positive if abs(op1) > abs(op2), 0 if abs(op1) = abs(op2), a negative if abs(op1) < abs(op2)
	z_cmp_abs_ui :: proc(#by_ptr op1: Integer, op2: c.ulong) -> c.int ---
	// Set rop to the one's complement of op
	z_com :: proc(rop: ^Integer, #by_ptr op: Integer) ---
	// Set rop to complement bit of bit_index
	z_combit :: proc(rop: ^Integer, bit_index: c.ulong) ---
	// Returns true if num is congruent to congruent % divisor
	Z_congruent_p :: proc(#by_ptr num, congruent, divisor: Integer) -> b32 ---
	// Returns true if num is congruent to congruent % 2 ^ bits
	z_congruent_2exp_p :: proc(#by_ptr num, congruent: Integer, bits: Bit_Count) -> b32 ---
	// Returns true if num is congruent to congruent % divisor
	Z_congruent_ui_p :: proc(#by_ptr num: Integer, congruent, divisor: c.ulong) -> b32 ---
	// Divide numerator by divisor returning quotient ONLY if numerator can be divided by divisor
	z_divexact :: proc(quotient: ^Integer, #by_ptr numerator, divisor: Integer) ---
	// Divide numerator by divisor returning quotient ONLY if numerator can be divided by divisor
	z_divexact_ui :: proc(quotient: ^Integer, #by_ptr numerator: Integer, divisor: c.ulong) ---
	// Returns true if numerator is EXACTLY divisible by divisor
	z_divisible_p :: proc(#by_ptr numerator, divisor: Integer) -> b32 ---
	// Returns true if numerator is EXACTLY divisible by divisor
	z_divisible_ui_p :: proc(#by_ptr numerator: Integer, divisor: c.ulong) -> b32 ---
	// Returns true if numerator is EXACTLY divisible by 2 ^ bits
	z_divisible_2exp_p :: proc(#by_ptr numerator: Integer, bits: Bit_Count) -> b32 ---
	// Prints the num to stdout in base 10
	//
	// NOTE: prefer z_out_str if you want control over allocations or out stream
	z_dump :: proc(#by_ptr num: Integer) ---
	// Fill rop with word data from op
	//
	// The parameters specify the format of the data produced. Each word will be size bytes and order can be 1 for most significant word first or -1 for least significant first. Within each word
	// endian can be 1 for most significant byte first, -1 for least significant first, or 0 for the native endianness of the host CPU. The most significant nails bits of each word are unused and set
	// to zero, this can be 0 to produce full words
	//
	// The number of words produced is written to *countp, or countp can be NULL to discard the count. rop must have enough space for the data, or if rop is NULL then a result array of the necessary
	// size is allocated using the current GMP allocation function (see Custom Allocation). In either case the return value is the destination used, either rop or the allocated block
	//
	// If op is non-zero then the most significant word produced will be non-zero. If op is zero then the count returned will be zero and nothing written to rop. If rop is NULL in this case, no block
	// is allocated, just NULL is returned.
	//
	// The sign of op is ignored, just the absolute value is exported. An application can use mpz_sgn to get the sign and handle it as desired. (see Comparison Functions)
	//
	// There are no data alignment restrictions on rop, any address is allowed.
	//
	// When an application is allocating space itself the required size can be determined with a calculation like the following. Since mpz_sizeinbase always returns at least 1, count here will be at
	// least one, which avoids any portability problems with malloc(0), though if z is zero no space at all is actually needed (or written).
	//
	// numb := 8*size - nail;
	//
	// count := (z_sizeinbase(z, 2) + numb-1) / numb;
	//
	// p := new(count * size);
	z_export :: proc(rop: rawptr, countp: ^c.size_t, order: c.int, size: c.size_t, endian: c.int, nails: c.size_t, #by_ptr op: Integer) -> rawptr ---
	// Set rop to the factorial of n (n!)
	z_fac_ui :: proc(rop: ^Integer, n: c.ulong) ---
	// Set rop to the double factorial of n (n!!)
	z_2fac_ui :: proc(rop: ^Integer, n: c.ulong) ---
	// Set rop to the m-multi-factorial of n (n!^m)
	z_fac_uiui :: proc(rop: ^Integer, n, m: c.ulong) ---
	// Set rop to the primorial of n, i.e. the product of all positive primes <= n
	z_primorial_ui :: proc(rop: ^Integer, n: c.ulong) ---
	// Divide returning the quotient floored
	z_fdiv_q :: proc(quotient: ^Integer, #by_ptr numerator, divisor: Integer) ---
	// Divide numerator by 2 ^ bits returning the quotient floored
	z_fdiv_q_2exp :: proc(quotient: ^Integer, #by_ptr numerator: Integer, bits: Bit_Count) ---
	// Divide returning the quotient floored
	z_fdiv_q_ui :: proc(quotient: ^Integer, #by_ptr numerator: Integer, divisor: c.ulong) -> c.ulong ---
	// Divide returning the quotient and remainder floored
	z_fdiv_qr :: proc(quotient, remainder: ^Integer, #by_ptr numerator, divisor: Integer) ---
	// Divide returning the quotient and remainder floored
	z_fdiv_qr_ui :: proc(quotient, remainder: ^Integer, #by_ptr numerator: Integer, divisor: c.ulong) -> c.ulong ---
	// Divide returning the remainder floored
	z_fdiv_r :: proc(remainder: ^Integer, #by_ptr numerator, divisor: Integer) ---
	// Divide numerator by 2 ^ bits returning the remainder floored
	z_fdiv_r_2exp :: proc(remainder: ^Integer, #by_ptr numerator: Integer, bits: Bit_Count) ---
	// Divide returning the remainder floored
	z_fdiv_r_ui :: proc(remainder: ^Integer, #by_ptr numerator: Integer, divisor: c.ulong) -> c.ulong ---
	// Divide returning the remainder floored
	z_fdiv_ui :: proc(#by_ptr numerator: Integer, divisor: c.ulong) -> c.ulong ---
	// Set Fn to the nth Fibonacci number
	z_fib_ui :: proc(Fn: ^Integer, n: c.ulong) ---
	// Set Fn to the nth Fibonacci number and Fnsub1 to the n-1th Fibonacci number
	z_fib2_ui :: proc(Fn, Fnsub1: ^Integer, n: c.ulong) ---
	// Returns true if num can fit in a i32
	z_fits_sint_p :: proc(#by_ptr num: Integer) -> b32 ---
	// Returns true if num can fit in a i64
	z_fits_slong_p :: proc(#by_ptr num: Integer) -> b32 ---
	// Returns true if num can fit in a i16
	z_fits_sshort_p :: proc(#by_ptr num: Integer) -> b32 ---
	// Returns true if num can fit in a u32
	z_fits_uint_p :: proc(#by_ptr num: Integer) -> b32 ---
	// Returns true if num can fit in a u64
	z_fits_ulong_p :: proc(#by_ptr num: Integer) -> b32 ---
	// Returns true if num can fit in a u16
	z_fits_ushort_p :: proc(#by_ptr num: Integer) -> b32 ---
	// Set rop to the greatest common divisor of op1 and op2, always returns a positive rop unless op1 and op2 are 0, then rop is 0
	z_gcd :: proc(rop: ^Integer, #by_ptr op1, op2: Integer) ---
	// Set rop to the greatest common divisor of op1 and op2, always returns a positive rop unless op1 and op2 are 0, then rop is 0
	z_gcd_ui :: proc(rop: ^Integer, #by_ptr op1: Integer, op2: c.ulong) -> c.ulong ---
	// Set g to the greatest common divisor, of num1 and num2, and set s and t to coefficients satisfying num1*s + num2*t = g
	z_gcdext :: proc(g, s, t: ^Integer, #by_ptr num1, num2: Integer) ---
	// Convert num to a double, truncating if necessary
	z_get_d :: proc(#by_ptr num: Integer) -> c.double ---
	// Convert num to a double, truncating if necessary. Returns the exponent separately
	z_get_d_2exp :: proc(exp: ^c.long, #by_ptr num: Integer) -> c.double ---
	// Convert num to a signed long, truncating if necessary
	z_get_si :: proc(#by_ptr num: Integer) -> c.long ---
	// The returned string is either the given container or an allocated string if the contrainer is not large enough
	z_get_str :: proc(container: cstring, base: c.int, #by_ptr num: Integer) -> cstring ---
	// Convert num to an unsigned long (absolute value), truncating if necessary
	z_get_ui :: proc(#by_ptr num: Integer) -> c.ulong ---
	// Return limb n from num, the least significant limb is 0, returns 0 if n is greater than the limb amount
	z_getlimbn :: proc(#by_ptr num: Integer, n: c.size_t) -> Limb ---
	// If op1 and op2 are both >= 0 or <0, return the hamming distance between op1 and op2 (number of bits different), else return max(u64)
	z_hamdist :: proc(#by_ptr op1, op2: Integer) -> Bit_Count ---
	// Set rop from an array of word data at op
	//
	// The parameters specify the format of the data. count many words are read, each size bytes. order can be 1 for most significant word first or -1 for least significant first.
	// Within each word
	// endian can be 1 for most significant byte first, -1 for least significant first, or 0 for the native endianness of the host CPU. The most significant nails bits of each word
	// are skipped, this can be 0 to use the full words
	//
	// There is no sign taken from the data, rop will simply be a positive integer. An application can handle any sign itself, and apply it for instance with mpz_neg
	//
	// There are no data alignment restrictions on op, any address is allowed
	//
	// Here’s an example converting an array of unsigned long data, most significant element first, and host byte order within each value
	//
	// a: [20]u64
	//
	// z: Integer
	//
	// /* Initalize z and a */
	//
	// z_import(&z, len(a), 1, size_of(a[0]), 0, 0, &a)
	//
	// This example assumes the full sizeof bytes are used for data in the given type, which is usually true, and certainly true for unsigned long everywhere we know of. However on
	// Cray vector systems it may be noted that short and int are always stored in 8 bytes (and with sizeof indicating that) but use only 32 or 46 bits. The nails feature can account
	// for this, by passing for instance 8*sizeof(int)-INT_BIT
	z_import :: proc(rop: ^Integer, count: c.size_t, order: c.int, size: c.size_t, endian: c.int, nails: c.size_t, op: rawptr) ---
	// Initialize and set to 0
	z_init :: proc(num: ^Integer) ---
	// Initialize to n bits and set to 0
	z_init2 :: proc(num: ^Integer, bits: Bit_Count) ---
	// Initialize nums and set them to 0
	//
	// WARNING: You need to pass an Integer nil pointer yourself at the end
	z_inits :: proc(num: ^Integer, #c_vararg args: ..^Integer) ---
	// Initialize and set to src
	z_init_set :: proc(num: ^Integer, #by_ptr src: Integer) ---
	// Initialize and set to src floored
	z_init_set_d :: proc(num: ^Integer, src: c.double) ---
	// Initialize and set to src
	z_init_set_si :: proc(num: ^Integer, src: c.long) ---
	// If str is a valid string in base, 0 is returned, otherwise -1. You have to call clear even if -1 is returned
	z_init_set_str :: proc(num: ^Integer, src: cstring, base: c.int = 10) -> c.int ---
	// Initialize and set to src
	z_init_set_ui :: proc(num: ^Integer, src: c.ulong) ---
	// Input op from a stdio stream as a string in raw binary format (Big-Endian) with 4 bytes of size information and that many bytes of limbs, returns the number of bytes read
	z_inp_raw :: proc(num: ^Integer, src: ^libc.FILE) -> c.size_t ---
	// Input op to a stdio stream as a string of base, returns the number of bytes read
	z_inp_str :: proc(num: ^Integer, src: ^libc.FILE, base: c.int = 10) -> c.size_t ---
	// Set rop to the inverse of op1 % op2 and returns true if the inverse exists
	z_invert :: proc(rop: ^Integer, #by_ptr op1, op2: Integer) -> b32 ---
	// Set rop to op1 OR op2
	z_ior :: proc(rop: ^Integer, #by_ptr op1, op2: Integer) -> c.int ---
	// Set rop to the Jacobi symbol (a/b)
	//
	// WARNING: This is only defined if b is odd
	z_jacobi :: proc(#by_ptr a, b: Integer) -> c.int ---
	// Set rop to the Jacobi symbol (a/b) with the kroenecker extension (a/2) = (2/a) when a is odd or (a/2) = 0 when a is even
	//
	// NOTE: when b is odd the Jacobi symbol and Kroenecker symbol are identical
	z_kronecker_si :: proc(#by_ptr a: Integer, b: c.long) -> c.int ---
	// Set rop to the Jacobi symbol (a/b) with the kroenecker extension (a/2) = (2/a) when a is odd or (a/2) = 0 when a is even
	//
	// NOTE: when b is odd the Jacobi symbol and Kroenecker symbol are identical
	z_kronecker_ui :: proc(#by_ptr a: Integer, b: c.ulong) -> c.int ---
	// Set rop to the Jacobi symbol (a/b) with the kroenecker extension (a/2) = (2/a) when a is odd or (a/2) = 0 when a is even
	//
	// NOTE: when b is odd the Jacobi symbol and Kroenecker symbol are identical
	z_si_kronecker :: proc(a: c.long, #by_ptr b: Integer) -> c.int ---
	// Set rop to the Jacobi symbol (a/b) with the kroenecker extension (a/2) = (2/a) when a is odd or (a/2) = 0 when a is even
	//
	// NOTE: when b is odd the Jacobi symbol and Kroenecker symbol are identical
	z_ui_kronecker :: proc(a: c.ulong, #by_ptr b: Integer) -> c.int ---
	// Set rop to the least common multiplier of op1 and op2, always returns a positive rop unless op1 or op2 is 0, then rop is 0
	z_lcm :: proc(rop: ^Integer, #by_ptr op1, op2: Integer) ---
	// Set rop to the least common multiplier of op1 and op2, always returns a positive rop unless op1 or op2 is 0, then rop is 0
	z_lcm_ui :: proc(rop: ^Integer, #by_ptr op1: Integer, op2: c.ulong) ---
	// Set Ln to the nth Lucas number
	z_lucnum_ui :: proc(Ln: ^Integer, n: c.ulong) ---
	// Set Ln to the nth Lucas number and Lnsub1 to the n-1th Lucas number
	z_lucnum2_ui :: proc(Ln, Lnsub1: ^Integer, n: c.ulong) ---
	// Returns if num is prime using the millerrabin method, the probability of a false positive is (1/4)^reps
	//
	// NOTE: A reasonable value of reps is 25
	z_millerrabin :: proc(#by_ptr num: Integer, reps: c.int) -> Is_Prime ---
	// Set remainder to numerator % divisor
	z_mod :: proc(remainder: ^Integer, #by_ptr numerator, divisor: Integer) ---
	// Set rop to op1 * op2
	z_mul :: proc(rop: ^Integer, #by_ptr op1, op2: Integer) ---
	// Set rop to op1 * 2 ^ (op2), or op1 << op2
	z_mul_2exp :: proc(rop: ^Integer, #by_ptr op1: Integer, op2: c.ulong) ---
	// Set rop to op1 * op2
	z_mul_si :: proc(rop: ^Integer, #by_ptr op1: Integer, op2: c.long) ---
	// Set rop to op1 * op2
	z_mul_ui :: proc(rop: ^Integer, #by_ptr op1: Integer, op2: c.ulong) ---
	// Set rop to -op
	z_neg :: proc(rop: ^Integer, #by_ptr op: Integer) ---
	// Set rop to the next prime > op
	z_nextprime :: proc(rop: ^Integer, #by_ptr op: Integer) ---
	// Set rop to the previous prime < op
	z_prevprime :: proc(rop: ^Integer, #by_ptr op: Integer) -> Is_Prime ---
	// Output op to a stdio stream as a string in raw binary format (Big-Endian) with 4 bytes of size information and that many bytes of limbs, returns the number of bytes written
	z_out_raw :: proc(stream: ^libc.FILE, #by_ptr src: Integer) -> c.size_t ---
	// Output op to a stdio stream as a string of base, returns the number of bytes written
	z_out_str :: proc(stream: ^libc.FILE, base: c.int, #by_ptr src: Integer) -> c.size_t ---
	// Returns true if num is a perfect power, i.e. there exists integers A and B, with B>1, such that num equals A raised to the power B.
	//
	// NOTE: both 0 and 1 are considered perfect powers
	z_perfect_power_p :: proc(#by_ptr num: Integer) -> b32 ---
	// Returns true if num is a perfect square, i.e. the sqrt of num is an integer
	//
	// NOTE: both 0 and 1 are considered perfect squares
	z_perfect_square_p :: proc(#by_ptr num: Integer) -> b32 ---
	// If op >= 0, returns the number of 1 bits, if op < 0, returns max(u64)
	z_popcount :: proc(#by_ptr op: Integer) -> Bit_Count ---
	// Set rop to base ^ exp
	z_pow_ui :: proc(rop: ^Integer, #by_ptr base: Integer, exp: c.ulong) ---
	// Set rop to  base ^ exp % mod
	z_powm :: proc(rop: ^Integer, #by_ptr base, exp, mod: Integer) ---
	// Set rop to  base ^ exp % mod IFF exp > 0 and mod is odd
	z_powm_sec :: proc(rop: ^Integer, #by_ptr base, exp, mod: Integer) ---
	// Set rop to  base ^ exp % mod
	z_powm_ui :: proc(rop: ^Integer, #by_ptr base: Integer, exp: c.ulong, #by_ptr mod: Integer) ---
	// Determine whether n is prime, higher reps reduce the chance of a .NON_PRIME being .PROBABLE_PRIME
	//
	// NOTE: Reasonable values of reps are 15-30
	z_probab_prime_p :: proc(#by_ptr num: Integer, reps: c.int) -> Is_Prime ---
	// Generate a random integer of at most max_size limbs
	@(deprecated="Use z_urandomb or z_urandomm instead")
	z_random :: proc(rop: ^Integer, max_size: c.long) ---
	// Generate a random integer of at most max_size limbs with long strings of zeros and ones in binary representation in the range 2^(n-1)..=2^n-1
	@(deprecated="Use z_rrandomb instead")
	z_random2 :: proc(rop: ^Integer, n_limbs: c.long) ---
	// Change the space allocated for x to n bits, if the bits is not large enough, num is set to 0
	z_realloc2 :: proc(num: ^Integer, bits: Bit_Count) ---
	// Remove all occurences of the factor from num and store the result in rop, returns how many times the factor was removed
	z_remove :: proc(rop: ^Integer, #by_ptr num, factor: Integer) -> c.ulong ---
	// Set rop to the truncated integer part of the nth root of op, returns true if the computation was exact
	z_root :: proc(rop: ^Integer, #by_ptr op: Integer, n: c.ulong) ---
	// Set rop to the truncated integer part of the nth root of op and rem to the remainder
	z_rootrem :: proc(rop, rem: ^Integer, #by_ptr op: Integer, n: c.ulong) ---
	// Generate a random integer with long strings of zeros and ones in binary representation in the range 2^(n-1)..=2^n-1
	//
	// WARNING: state must be initialized by randinit
	z_rrandomb :: proc(rop: ^Integer, state: ^Random_State, bits: Bit_Count) ---
	// Scan num from the starting_bit and return the first 0 bit found, if no 0 bit is found, max(u64) is returned
	z_scan0 :: proc(#by_ptr num: Integer, starting_bit: c.ulong = 0) ---
	// Scan num from the starting_bit and return the first 1 bit found, if no 1 bit is found, max(u64) is returned
	z_scan1 :: proc(#by_ptr num: Integer, starting_bit: c.ulong = 0) ---
	// Set to src
	z_set :: proc(num: ^Integer, #by_ptr src: Integer) ---
	// Set to src floored
	z_set_d :: proc(num: ^Integer, src: c.double) ---
	// Set to src floored
	z_set_f :: proc(num: ^Integer, #by_ptr src: Float) ---
	// Set to src floored
	z_set_q :: proc(num: ^Integer, #by_ptr src: Rational) ---
	// Set to src
	z_set_si :: proc(num: ^Integer, src: c.long) ---
	// If str is a valid string in base, 0 is returned, otherwise -1
	z_set_str :: proc(num: ^Integer, src: cstring, base: c.int = 10) -> c.int ---
	// Set to src
	z_set_ui :: proc(num: ^Integer, src: c.ulong) ---
	// Set bit at bit_index
	z_setbit :: proc(num: ^Integer, bit_index: c.ulong) ---
	// Returns the limb count of num
	z_size :: proc(#by_ptr num: Integer) -> c.size_t ---
	// Returns the size of num in base, the result may return a size too long by 1 digit
	//
	// NOTE: base can very from 2 to 62, the result is always exact if base is a power of 2
	z_sizeinbase :: proc(#by_ptr num: Integer, base: c.int = 10) -> c.size_t ---
	// Sets rop to the square root of op floored
	z_sqrt :: proc(rop: ^Integer, #by_ptr op: Integer) ---
	// Sets rop to the square root of op floored and remainder to its remainder
	z_sqrtrem :: proc(rop, remainder: ^Integer, #by_ptr op: Integer) ---
	// Set rop to op1 - op2
	z_sub :: proc(rop: ^Integer, #by_ptr op1, op2: Integer) ---
	// Set rop to op1 - op2
	z_sub_ui :: proc(rop: ^Integer, #by_ptr op1: Integer, op2: c.ulong) ---
	// Set rop to op1 - op2
	z_ui_sub :: proc(rop: ^Integer, op1: c.ulong, #by_ptr op2: Integer) ---
	// Set rop to rop - op1 * op2
	z_submul :: proc(rop: ^Integer, #by_ptr op1, op2: Integer) ---
	// Set rop to rop - op1 * op2
	z_submul_ui :: proc(rop: ^Integer, #by_ptr op1: Integer, op2: c.ulong) ---
	// Swaps efficiently num1 and num2
	z_swap :: proc(num1, num2: ^Integer) ---
	// Divide returning the quotient truncated
	z_tdiv_q :: proc(quotient: ^Integer, #by_ptr numerator, divisor: Integer) ---
	// Divide numerator by 2 ^ bits returning the quotient truncated
	z_tdiv_q_2exp :: proc(quotient: ^Integer, #by_ptr numerator: Integer, bits: Bit_Count) ---
	// Divide returning the quotient truncated
	z_tdiv_q_ui :: proc(quotient: ^Integer, #by_ptr numerator: Integer, divisor: c.ulong) -> c.ulong ---
	// Divide returning the quotient and remainder truncated
	z_tdiv_qr :: proc(quotient, remainder: ^Integer, #by_ptr numerator, divisor: Integer) ---
	// Divide returning the quotient and remainder truncated
	z_tdiv_qr_ui :: proc(quotient, remainder: ^Integer, #by_ptr numerator: Integer, divisor: c.ulong) -> c.ulong ---
	// Duvude returning the remainder truncated
	z_tdiv_r :: proc(remainder: ^Integer, #by_ptr numerator, divisor: Integer) ---
	// Divide numerator by 2 ^ bits returning the remainder truncated
	z_tdiv_r_2exp :: proc(remainder: ^Integer, #by_ptr numerator: Integer, bits: Bit_Count) ---
	// Divide returning the remainder truncated
	z_tdiv_r_ui :: proc(remainder: ^Integer, #by_ptr numerator: Integer, divisor: c.ulong) -> c.ulong ---
	// Divide returning the remainder truncated
	z_tdiv_ui :: proc(#by_ptr numerator: Integer, divisor: c.ulong) -> c.ulong ---
	// Test bit at bit_index and return true if bit is 1
	z_tstbit :: proc(#by_ptr num: Integer, bit_index: c.ulong) -> b32 ---
	// Set rop to base ^ exp
	z_ui_pow_ui :: proc(rop: ^Integer, base, exp: c.ulong) ---
	// Generate a uniformely distributed random integer in the range 0 ..= 2^n-1 bits
	//
	// WARNING: state must be initialized by randinit
	z_urandomb :: proc(rop: ^Integer, random: ^Random_State, bits: Bit_Count) ---
	// Generate a uniformely distributed random integer in the range 0 ..= n-1 digits
	//
	// WARNING: state must be initialized by randinit
	z_urandomm :: proc(rop: ^Integer, random: ^Random_State, #by_ptr src: Integer) ---
	// Set rop to op1 XOR op2
	z_xor :: proc(rop: ^Integer, #by_ptr op1, op2: Integer) ---
	// Returns a pointer to the limb array, representing the absolute value of num
	//
	// WARNING: This is intended for read-only purposes
	z_limbs_read :: proc(#by_ptr num: Integer) -> [^]Limb ---
	// Returns a pointer to the limb array, allocated as necessary for n limbs
	//
	// WARNING: The returned array may destroy the old value and return unspecified content
	z_limbs_write :: proc(num: ^Integer, n: c.long) -> [^]Limb ---
	// Returns a pointer to the limb array, allocated as necessary for n limbs
	z_limbs_modify :: proc(num: ^Integer, n: c.long) -> [^]Limb ---
	// Updates the internal size field of num after writing to the limb array pointer returned by z_limbs_write or z_limbs_modify, the sign of s is used to update the sign of num
	//
	// NOTE: this function does not reallocate, therefore the pointer remains valid
	//
	// /* from an Integer x */
	//
	// n := z_size(x)
	//
	// xp := z_limbs_modify(&x, 2 * n)
	//
	// for i in 0..<n {
	// 	xp[n+i] = xp[n - 1 - i]
	// }
	//
	// z_limbs_finish(&x, z_sgn(x) < 0 ? -2*n : 2*n)
	z_limbs_finish :: proc(num: ^Integer, size: c.long) ---
	// Special initialization of x, using the given limb array and size
	//
	// WARNING: This is intended for read-only purposes
	z_roinit_n :: proc(num: ^Integer, limbs: [^]Limb, size: c.long) -> ^Integer ---
}

// Set remainder to numerator % divisor
z_mod_ui :: z_fdiv_r_ui

// Set rop to the Legendre symbol (a/p)
//
// WARNING: This is only defined for p an odd positive prime
z_legendre :: z_jacobi

// Set rop to the Jacobi symbol (a/b) with the kroenecker extension (a/2) = (2/a) when a is odd or (a/2) = 0 when a is even
//
// NOTE: when b is odd the Jacobi symbol and Kroenecker symbol are identical
z_kronecker :: z_jacobi

// Returns -1 if num<0, 0 if num==0, 1 if num>0
@(require_results)
z_sgn :: #force_inline proc "contextless" (#by_ptr num: Integer) -> c.int {
	if num._size < 0 {
		return -1
	}
	if num._size > 0 {
		return 1
	}
	return 0
}
// Determine if num is odd
@(require_results)
z_odd :: #force_inline proc "contextless" (#by_ptr num: Integer) -> b32 {
	return num._size != 0 && (num._limbs[0] & 1) == 1
}

// Determine if num is even
@(require_results)
z_even :: #force_inline proc "contextless" (#by_ptr num: Integer) -> b32 {
	return !z_odd(num)
}

// Rational functions
@(default_calling_convention="c", link_prefix="__gmp", require_results)
foreign lib {
	// Set rop to abs(op)
	q_abs :: proc(rop: ^Rational, #by_ptr op: Rational) ---
	// Set rop to op1 + op2
	q_add :: proc(rop: ^Rational, #by_ptr op1, op2: Rational) ---
	// Set num to its canonical form, i.e. 12/4 to 3/1
	q_canonicalize :: proc(num: ^Rational) ---
	// Clear a Rational
	q_clear :: proc(num: ^Rational) ---
	// Clear Rational numbers
	//
	// WARNING: You need to pass a nil Rational pointer at the end
	q_clears :: proc(num: ^Rational, #c_vararg args: ..^Rational) ---
	// Returns a positive if op1 > op2, 0 if op1 = op2, a negative if op1 < op2
	q_cmp :: proc(#by_ptr op1, op2: Rational) -> c.int ---
	// Returns a positive if op1 > num2/den2, 0 if op1 = num2/den2, a negative if op1 < num2/den2
	q_cmp_si :: proc(#by_ptr op1: Rational, num2: c.long, den2: c.ulong) -> c.int ---
	// Returns a positive if op1 > num2/den2, 0 if op1 = num2/den2, a negative if op1 < num2/den2
	q_cmp_ui :: proc(#by_ptr op1: Rational, num2, den2: c.ulong) -> c.int ---
	// Returns a positive if op1 > op2, 0 if op1 = op2, a negative if op1 < op2
	q_cmp_z :: proc(#by_ptr op1: Rational, #by_ptr op2: Integer) -> c.int ---
	// Set rop to numerator / divisor
	q_div :: proc(rop: ^Rational, #by_ptr numerator, divisor: Rational) ---
	// Set rop to numerator / 2 ^ bits
	q_div_2exp :: proc(rop: ^Rational, #by_ptr numerator: Rational, bits: Bit_Count) ---
	// Returns op1 == op2
	q_equal :: proc(#by_ptr op1, op2: Rational) -> b32 ---
	// Set numerator to num's numerator
	q_get_num :: proc(numerator: ^Integer, #by_ptr num: Rational) ---
	// Set denominator to num's denominator
	q_get_den :: proc(denominator: ^Integer, #by_ptr num: Rational) ---
	// Convert to a double, truncating if necessary
	q_get_d :: proc(#by_ptr num: Rational) -> c.double ---
	// The returned string (num/den or just num if den == 1) is either the given container or an allocated string if the contrainer is not large enough
	q_get_str :: proc(container: cstring, base: c.int, #by_ptr num: Rational) -> cstring ---
	// Initialize a Rational and set to 0/1
	q_init :: proc(num: ^Rational) ---
	// Initialize and set to 0/1 a list of Rational numbers
	//
	// WARNING: You have to provide a nil Rational pointer at the end
	q_inits :: proc(num: ^Rational, #c_vararg args: ..^Rational) ---
	// Input op to a stdio stream as a string of base, returns the number of bytes read
	q_inp_str :: proc(num: ^Rational, src: ^libc.FILE, base: c.int = 10) -> c.size_t ---
	// Set rop to 1 / op
	//
	// WARNING: If den is 0, this results in a division by 0
	q_inv :: proc(rop: ^Rational, #by_ptr op: Rational) ---
	// Set rop to op1 * op2
	q_mul :: proc(rop: ^Rational, #by_ptr op1, op2: Rational) ---
	// Set rop to op1 * 2 ^ bits
	q_mul_2exp :: proc(rop: ^Rational, #by_ptr op1: Rational, bits: Bit_Count) ---
	// Set rop to -op
	q_neg :: proc(rop: ^Rational, #by_ptr op: Rational) ---
	// Output op to a stdio stream as a string of base, returns the number of bytes written
	q_out_str :: proc(stream: ^libc.FILE, base: c.int, #by_ptr src: Rational) -> c.size_t ---
	// Set rop to op
	q_set :: proc(rop: ^Rational, #by_ptr op: Rational) ---
	// Set rop to op
	q_set_d :: proc(rop: ^Rational, op: c.double) ---
	// Set rop's denominator to op
	q_set_den :: proc(rop: ^Rational, #by_ptr op: Integer) ---
	// Set rop to op
	q_set_f :: proc(rop: ^Rational, #by_ptr op: Float) ---
	// Set rop's numerator to op
	q_set_num :: proc(rop: ^Rational, #by_ptr op: Integer) ---
	// Set rop to num/den
	q_set_si :: proc(rop: ^Rational, num: c.long, den: c.ulong) ---
	// Set rop to str in the given base, returns 0 if success and -1 if failed
	//
	// The given string can be an integer or a fraction
	//
	// NOTE: The fraction has to be in canonical form to do operations on it, if not call q_canonicalize
	q_set_str :: proc(rop: ^Rational, str: cstring, base: c.int = 10) -> c.int ---
	// Set rop to num/den
	q_set_ui :: proc(rop: ^Rational, num, den: c.ulong) ---
	// Set rop to op
	q_set_z :: proc(rop: ^Rational, #by_ptr op: Integer) ---
	// Set rop to op1 - op2
	q_sub :: proc(rop: ^Rational, #by_ptr op1, op2: Rational) ---
	// Swap num1 and num2 efficiently
	q_swap :: proc(num1, num2: ^Rational) ---
}

// Returns -1 if num<0, 0 if num==0, 1 if num>0
@(require_results)
q_sgn :: #force_inline proc "contextless" (#by_ptr num: Rational) -> c.int {
	if num._numerator._size < 0 {
		return -1
	}
	if num._numerator._size > 0 {
		return 1
	}
	return 0
}

// Float functions
@(default_calling_convention="c", link_prefix="__gmp", require_results)
foreign lib {
	// Set rop to abs(op)
	f_abs :: proc(rop: ^Float, #by_ptr op: Float) ---
	// Set rop to op1 + op2
	f_add :: proc(rop: ^Float, #by_ptr op1, op2: Float) ---
	// Set rop to op1 + op2
	f_add_ui :: proc(rop: ^Float, #by_ptr op1: Float, op2: c.ulong) ---
	// Set rop to op ceiled
	f_ceil :: proc(rop: ^Float, #by_ptr op: Float) ---
	// Clear a Float
	f_clear :: proc(num: ^Float) ---
	// Clear Floats
	//
	// WARNING: You need to provide a nil pointer at the end
	f_clears :: proc(num: ^Float, #c_vararg args: ..^Float) ---
	// Returns a positive if op1 > op2, 0 if op1 = op2, a negative if op1 < op2
	f_cmp :: proc(#by_ptr op1, op2: Float) -> c.int ---
	// Returns a positive if op1 > op2, 0 if op1 = op2, a negative if op1 < op2
	//
	// WARNING: undefined if op2 is NaN
	f_cmp_d :: proc(#by_ptr op1: Float, op2: c.double) -> c.int ---
	// Returns a positive if op1 > op2, 0 if op1 = op2, a negative if op1 < op2
	f_cmp_si :: proc(#by_ptr op1: Float, op2: c.long) -> c.int ---
	// Returns a positive if op1 > op2, 0 if op1 = op2, a negative if op1 < op2
	f_cmp_ui :: proc(#by_ptr op1: Float, op2: c.ulong) -> c.int ---
	// Returns a positive if op1 > op2, 0 if op1 = op2, a negative if op1 < op2
	f_cmp_z :: proc(#by_ptr op1: Float, #by_ptr op2: Integer) -> c.int ---
	// Set rop to op1 / op2
	f_div :: proc(rop: ^Float, #by_ptr op1, op2: Float) ---
	// Set rop to op1 / 2 ^ bits
	f_div_2exp :: proc(rop: ^Float, #by_ptr op1: Float, bits: Bit_Count) ---
	// Set rop to op1 / op2
	f_div_ui :: proc(rop: ^Float, #by_ptr op1: Float, op2: c.ulong) ---
	// Returns true if the first n bits of op1 and op2 are equal
	@(deprecated="This procedure is ill defined and should not be used")
	f_eq :: proc(#by_ptr op1, op2: Float, bits: Bit_Count) -> b32 ---
	// Return true if num truncated fits in an int
	f_fits_sint_p :: proc(#by_ptr num: Float) -> b32 ---
	// Return true if num truncated fits in a long
	f_fits_slong_p :: proc(#by_ptr num: Float) -> b32 ---
	// Return true if num truncated fits in an short
	f_fits_sshort_p :: proc(#by_ptr num: Float) -> b32 ---
	// Return true if num truncated fits in a uint
	f_fits_uint_p :: proc(#by_ptr num: Float) -> b32 ---
	// Return true if num truncated fits in a ulong
	f_fits_ulong_p :: proc(#by_ptr num: Float) -> b32 ---
	// Return true if num truncated fits in a ushort
	f_fits_ushort_p :: proc(#by_ptr num: Float) -> b32 ---
	// Set rop to op floored
	f_floor :: proc(rop: ^Float, #by_ptr op: Float) ---
	// Convert num to a double truncating if necessary
	f_get_d :: proc(#by_ptr num: Float) -> c.double ---
	// Return the default precision used
	f_get_default_prec :: proc() -> Bit_Count ---
	// Convert num to a double truncating if necessary, the exponent is returned separately
	f_get_d_2exp :: proc(exp: ^c.long, #by_ptr num: Float) -> c.double ---
	// Return the current precision of num
	f_get_prec :: proc(#by_ptr num: Float) -> Bit_Count ---
	// Convert num to a long
	//
	// WARNING: If num is too large for a long, the results are undefined
	f_get_si :: proc(#by_ptr num: Float) -> c.long ---
	f_get_str :: proc(container: cstring, exp: ^c.long, base: c.int, n_digits: c.size_t, #by_ptr num: Float) -> cstring ---
	// Convert num to a ulong
	//
	// WARNING: If num is too large for a ulong, the results are undefined
	f_get_ui :: proc(#by_ptr num: Float) -> c.ulong ---
	// Initialize and set to 0, precision is undefined unless f_set_default_prec has been called
	f_init :: proc(num: ^Float) ---
	// Initialize and set to 0, precision will be n bits
	f_init2 :: proc(num: ^Float, bits: Bit_Count) ---
	// Initialize and set to 0 a list of Floats
	//
	// WARNING: You need to provide a nil pointer at the end
	f_inits :: proc(num: ^Float, #c_vararg args: ..^Float) ---
	// Initialize and set rop to op
	f_init_set :: proc(rop: ^Float, #by_ptr op: Float) ---
	// Initialize and set rop to op
	f_init_set_d :: proc(rop: ^Float, op: c.double) ---
	// Initialize and set rop to op
	f_init_set_si :: proc(rop: ^Float, op: c.long) ---
	// Initialize and set rop to op in str, the string is of the form Man@Exp or if the base is <= 10, ManeExp or simply Man, 0 is returned if the str is valid, otherwise -1
	f_init_set_str :: proc(rop: ^Float, str: cstring, base: c.int = 10) -> c.int ---
	// Initialize and set rop to op
	f_init_set_ui :: proc(rop: ^Float, op: c.ulong) ---
	// Read a string in base from stream and put the num in rop, return the number of bytes read
	f_inp_str :: proc(rop: ^Float, stream: ^libc.FILE, base: c.int = 10) -> c.size_t ---
	// Return true if num is an integer
	f_integer_p :: proc(#by_ptr num: Float) -> b32 ---
	// Set rop to op1 * op2
	f_mul :: proc(rop: ^Float, #by_ptr op1, op2: Float) ---
	// Set rop to op1 * 2 ^ bits
	f_mul_2exp :: proc(rop: ^Float, #by_ptr op1: Float, op2: Bit_Count) ---
	// Set rop to op1 * op2
	f_mul_ui :: proc(rop: ^Float, #by_ptr op1: Float, op2: c.ulong) ---
	// Set rop to -op
	f_neg :: proc(rop: ^Float, #by_ptr op: Float) ---
	// Print num to stream as a string of digits and return the number of bytes written
	f_out_str :: proc(stream: ^libc.FILE, base: c.int, n_digits: c.size_t, #by_ptr num: Float) -> c.size_t ---
	// Set rop to op1 ^ op2
	f_pow_ui :: proc(rop: ^Float, #by_ptr op1: Float, op2: c.ulong) ---
	// Set rop to a random float of at most n_limbs, with long strings of 0 and 1 in binary, when n_limbs is negative, a negative random number is generated.
	// The exponent is in the interval of -exp to exp
	f_random2 :: proc(rop: ^Float, n_limbs, exp: c.long) ---
	// Set rop to the relative difference between op1 and op2: abs(op1-op2)/op1
	f_reldiff :: proc(rop: ^Float, #by_ptr op1, op2: Float) ---
	// Set rop to op
	f_set :: proc(rop: ^Float, #by_ptr op: Float) ---
	// Set rop to op
	f_set_d :: proc(rop: ^Float, op: c.double) ---
	// Set the default precision to be ***at least*** n bits
	//
	// WARNING: Previously initialized variables are unaffected
	f_set_default_prec :: proc(bits: Bit_Count) ---
	// Set the precision of rop to be ***at least*** n bits, the value in rop will be truncated
	//
	// WARNING: This reallocates and should not be used in a tight loop
	f_set_prec :: proc(rop: ^Float, bits: Bit_Count) ---
	// Set the precision of rop to be ***at least*** n bits, the value in rop will be unchanged until a new value is written to rop
	//
	// WARNING: precision should not be greater than current precision
	//
	// WARNING: original precision should be restored using another f_set_prec_raw before clearing or using f_set_prec
	f_set_prec_raw :: proc(rop: ^Float, bits: Bit_Count) ---
	// Set rop to op
	f_set_q :: proc(rop: ^Float, #by_ptr op: Rational) ---
	// Set rop to op
	f_set_si :: proc(rop: ^Float, op: c.long) ---
	// Set rop to op in str, the string is of the form Man@Exp or if the base is <= 10, ManeExp or simply Man, 0 is returned if the str is valid, otherwise -1
	f_set_str :: proc(rop: ^Float, str: cstring, base: c.int = 10) -> c.int ---
	// Set rop to op
	f_set_ui :: proc(rop: ^Float, op: c.ulong) ---
	// Set rop to op
	f_set_z :: proc(rop: ^Float, #by_ptr op: Integer) ---
	// Return the size of num
	f_size :: proc(#by_ptr num: Float) -> c.size_t ---
	// Set rop to sqrt(op)
	f_sqrt :: proc(rop: ^Float, #by_ptr op: Float) ---
	// Set rop to sqrt(op)
	f_sqrt_ui :: proc(rop: ^Float, op: c.ulong) ---
	// Set rop to op1 - op2
	f_sub :: proc(rop: ^Float, #by_ptr op1, op2: Float) ---
	// Set rop to op1 - op2
	f_sub_ui :: proc(rop: ^Float, #by_ptr op1: Float, op2: c.ulong) ---
	// Swap num1 and num2 efficiently
	f_swap :: proc(num1, num2: ^Float) ---
	// Set rop to op truncated towards 0
	f_trunc :: proc(rop: ^Float, #by_ptr op: Float) ---
	// Set rop to op1 / op2
	f_ui_div :: proc(rop: ^Float, op1: c.ulong, #by_ptr op2: Float) ---
	// Set rop to op1 - op2
	f_ui_sub :: proc(rop: ^Float, op1: c.ulong, #by_ptr op2: Float) ---
	// Set rop to a uniformely distributed random float, such that 0 <= rop < 1, with n bits significant in the mantissa
	//
	// WARNING: state must be initialized by randinit
	f_urandomb :: proc(rop: ^Float, state: ^Random_State, bits: Bit_Count) ---
}

// Returns -1 if num<0, 0 if num==0, 1 if num>0
@(require_results)
f_sgn :: #force_inline proc "contextless" (#by_ptr num: Float) -> c.int {
	if num._size < 0 {
		return -1
	}
	if num._size > 0 {
		return 1
	}
	return 0
}

// Random number functions
@(default_calling_convention="c", link_prefix="__gmp_", require_results)
foreign lib {
	@(deprecated="Obsolete")
	randinit :: proc(state: ^Random_State, algorithm: Random_Algorithm, #c_vararg args: ..any) ---
	// Initialize state with a default algorithm that is a compromise between speed and randomness
	randinit_default :: proc(state: ^Random_State) ---
	// Initialize state with a Linear Congruential algorithm: X = (A*X + C) % 2^M2EXP
	//
	// The low bits of X in this algorithm are not very random.  The least
	// significant bit will have a period no more than 2, and the second
	// bit no more than 4, etc.  For this reason only the high half of
	// each X is actually used.
	//
	// When a random number of more than M2EXP/2 bits is to be generated,
	// multiple iterations of the recurrence are used and the results
	// concatenated.
	randinit_lc_2exp :: proc(state: ^Random_State, #by_ptr A: Integer, C: c.ulong, M2EXP: Bit_Count) ---
	// Initialize STATE for a linear congruential algorithm as per
	// 'gmp_randinit_lc_2exp'.  A, C and M2EXP are selected from a table,
	// chosen so that SIZE bits (or more) of each X will be used, i.e.
	// M2EXP/2 >= SIZE.
	//
	// If successful the return value is non-zero.  If SIZE is bigger than
	// the table data provides then the return value is zero.  The maximum
	// SIZE currently supported is 128.
	//
	// randinit_lc_2exp_size
	randinit_lc_2exp_size :: proc(state: ^Random_State, SIZE: Bit_Count) -> c.int ---
	// Initialize state with a Mersenne Twister algorithm, fast and good randomness
	randinit_mt :: proc(state: ^Random_State) ---
	// Initialize and set state with op
	randinit_set :: proc(state: ^Random_State, #by_ptr other: Random_State) ---
	// Set an initial seed value into state
	randseed :: proc(state: ^Random_State, #by_ptr seed: Integer) ---
	// Set an initial seed value into state
	randseed_ui :: proc(state: ^Random_State, seed: c.ulong) ---
	// Clear memory in state
	randclear :: proc(state: ^Random_State) ---
	// Return a uniformly distributed random number of N bits, i.e. in the
	// range 0 to 2^N-1 inclusive.  N must be less than or equal to the
	// number of bits in an 'unsigned long'
	urandomb_ui :: proc(state: ^Random_State, n_bits: Bit_Count) -> c.ulong ---
	// Return a uniformly distributed random number in the range 0 to N-1,
	// inclusive
	urandomm_ui :: proc(state: ^Random_State, n_bits: Bit_Count) -> c.ulong ---
}
