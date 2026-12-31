RnaTranscription :: {}.{
	to_rna : Str -> Str
	to_rna = |dna| {
		dna
			|> Str.to_utf8
			|> List.map(to_complement)
			|> Str.from_utf8
			|> Try.ok_or("")
	}

	to_complement : U8 -> U8
	to_complement = |nucleotide| {
		match nucleotide {
			'G' => 'C'
			'C' => 'G'
			'T' => 'A'
			'A' => 'U'
			_ => nucleotide
		}
	}
}
