Raindrops :: {}.{
	factors = [(3, "Pling"), (5, "Plang"), (7, "Plong")]

	convert : U64 -> Str
	convert = |number| {
		sounds = factors
			.keep_if(|(factor, _)| number.is_multiple_of(factor))
			.map(|(_, sound)| sound)
		if (sounds.is_empty()) number.to_str() else Str.join_with(sounds, "")
	}
}
