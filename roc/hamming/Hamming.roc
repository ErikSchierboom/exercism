Hamming :: {}.{
	distance : Str, Str -> Try(U64, [StrandArgsWereNotOfEqualLength(Str, Str)])
	distance = |strand1, strand2| {
		chars1 = Str.to_utf8(strand1)
		chars2 = Str.to_utf8(strand2)

		if chars1.len() != chars2.len() {
			Err(StrandArgsWereNotOfEqualLength(strand1, strand2))
		} else {
			Ok(List.map2(chars1, chars2, |a, b| if (a == b) 0 else 1).sum())
		}
	}
}
