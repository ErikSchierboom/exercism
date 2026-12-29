Series :: {}.{
	slices : Str, U64 -> List(Str)
	slices = |string, slice_length| {
		chars = Str.to_utf8(string)
		if (slice_length < 1 or slice_length > chars.len())
			[]
		else
			(0..=chars.len() - slice_length)
				.iter()
				.map(|start| List.sublist(chars, { start, len: slice_length }) |> Str.from_utf8 |> Try.ok_or(""))
				.collect()
	}
}
