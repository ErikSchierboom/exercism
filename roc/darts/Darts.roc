Darts :: {}.{
	score : F64, F64 -> U64
	score = |x, y| {
		match x.pow(2) + y.pow(2) {
			distance if distance <= 1 => 10
			distance if distance <= 25 => 5
			distance if distance <= 100 => 1
			_ => 0
		}
	}
}
