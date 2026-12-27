LineUp :: {}.{
	format : Str, U64 -> Str
	format = |name, rank| {
		"${name}, you are the ${format_ordinal(rank)} customer we serve today. Thank you!"
	}

	format_ordinal : U64 -> Str
	format_ordinal = |rank| {
		match rank % 10 {
			1 if rank % 100 != 11 => "${rank.to_str()}st"
			2 if rank % 100 != 12 => "${rank.to_str()}nd"
			3 if rank % 100 != 13 => "${rank.to_str()}rd"
			_ => "${rank.to_str()}th"
		}
	}
}
