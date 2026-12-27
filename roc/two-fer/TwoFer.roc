TwoFer :: {}.{
	two_fer : [Name(Str), Anonymous] -> Str
	two_fer = |name| {
		recipient = match name {
			Name(named) => named
			Anonymous => "you"
		}
		"One for ${recipient}, one for me."
	}
}
