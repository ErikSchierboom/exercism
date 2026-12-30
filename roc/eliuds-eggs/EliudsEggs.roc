EliudsEggs :: {}.{
	egg_count : U64 -> U64
	egg_count = |number| {
		if number.is_zero() {
			0
		} else {
			number.bitwise_and(1) + egg_count(number.shr_wrap(1))
		}
	}
}
