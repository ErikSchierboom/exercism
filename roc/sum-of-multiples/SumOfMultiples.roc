SumOfMultiples :: {}.{
	sum_of_multiples : List(U64), U64 -> U64
	sum_of_multiples = |factors, limit| {
		is_multiple = |n| List.any(factors, |factor| factor != 0 and n % factor == 0)

		(1..<limit)
			|> Range.iter
			|> Iter.keep_if(is_multiple)
			|> Iter.sum
	}
}
