Isogram :: {}.{
	is_isogram : Str -> Bool
	is_isogram = |phrase| {
		phrase
			|> Str.with_ascii_lowercased
			|> Str.to_utf8
			|> List.keep_if(|c| c >= 'a' and c <= 'z')
			|> List.fold_try(
				Set.empty(),
				|acc, c| {
					if Set.contains(acc, c) {
						Err("duplicate")
					} else {
						Ok(Set.insert(acc, c))
					}
				},
			)
			|> Try.is_ok
	}
}
