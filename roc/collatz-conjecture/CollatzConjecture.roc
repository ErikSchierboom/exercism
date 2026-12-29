CollatzConjecture :: {}.{
	steps : U64 -> Try(U64, _)
	steps = |number| {
		if number == 0 {
			Err(NumberMustBePositive)
		} else {
			Ok(steps_helper(number, 0))
		}
	}

	steps_helper = |number, steps_taken| {
		match number {
			1 => steps_taken
			n => steps_helper(if (n % 2 == 0) n // 2 else 3 * n + 1, steps_taken + 1)
		}
	}
}
