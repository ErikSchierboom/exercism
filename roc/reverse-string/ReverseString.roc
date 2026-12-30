import unicode.Grapheme

ReverseString :: {}.{
	reverse : Str -> Str
	reverse = |string| {
		string
			|> Grapheme.split
			|> List.rev
			|> Str.join_with("")
	}
}
