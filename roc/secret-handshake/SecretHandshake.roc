SecretHandshake :: {}.{
	encoded_commands : Dict(U64, List(Str) -> List(Str))
	encoded_commands = Dict.from_list([(0b00001, |acc| List.append(acc, "wink")), (0b00010, |acc| List.append(acc, "double blink")), (0b00100, |acc| List.append(acc, "close your eyes")), (0b01000, |acc| List.append(acc, "jump")), (0b10000, List.rev)])

	commands : U64 -> List(Str)
	commands = |number| {
		encoded_commands
			|> Dict.fold(
				[],
				|acc, encoded_command, action| {
					if number.bitwise_and(encoded_command) == 0 {
						acc
					} else {
						action(acc)
					}
				},
			)
	}
}
