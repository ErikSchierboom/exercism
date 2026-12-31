import unicode.Scalar

MicroBlog :: {}.{
	truncate : Str -> Try(Str, _)
	truncate = |input| {
		input
			|> Scalar.iter
			|> Iter.take_first(5)
			|> Iter.map(|s| Scalar.to_str(s.scalar))
			|> Iter.collect
			|> List.fold_try("", |acc, str| str.map_ok(|s| Str.concat(acc, s)))
	}
}
