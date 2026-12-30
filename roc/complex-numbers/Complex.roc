Complex := { real : F64, imag : F64 }.{
	plus : Complex, Complex -> Complex
	plus = |z1, z2| {
		Complex.{ real: z1.real + z2.real, imag: z1.imag + z2.imag }
	}

	minus : Complex, Complex -> Complex
	minus = |z1, z2| {
		Complex.{ real: z1.real - z2.real, imag: z1.imag - z2.imag }
	}

	times : Complex, Complex -> Complex
	times = |z1, z2| {
		Complex.{ real: z1.real * z2.real - z1.imag * z2.imag, imag: z1.imag * z2.real + z1.real * z2.imag }
	}

	div_by : Complex, Complex -> Complex
	div_by = |z1, z2| {
		numerator = z1 * z2.conjugate()
		denominator = z2 * z2.conjugate()
		Complex.{ real: numerator.real / denominator.real, imag: numerator.imag / denominator.real }
	}

	conjugate : Complex -> Complex
	conjugate = |z| {
		Complex.{ real: z.real, imag: -z.imag }
	}

	abs : Complex -> F64
	abs = |z| {
		(z.real.pow(2) + z.imag.pow(2)).sqrt()
	}

	exp : Complex -> Complex
	exp = |z| {
		Complex.{ real: F64.e.pow(z.real) * z.imag.cos(), imag: F64.e.pow(z.real) * z.imag.sin() }
	}
}
