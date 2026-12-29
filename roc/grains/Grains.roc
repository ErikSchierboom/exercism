Grains :: {}.{
	grains_on_square : U8 -> Try(U64, _)
	grains_on_square = |square| {
		if square < 1 or square > 64 {
			Err(InvalidSquare)
		} else {
			Ok((2.U64).pow(U8.to_u64(square - 1)))
		}
	}

	total_grains : U64
	total_grains = U64.highest
}
