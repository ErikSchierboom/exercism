Resistor := [Ohms(Dec), Kiloohms(Dec), Megaohms(Dec), Gigaohms(Dec)].{
	Color : [
		Black,
		Brown,
		Red,
		Orange,
		Yellow,
		Green,
		Blue,
		Violet,
		Grey,
		White,
	]

	decode_colors : Color, Color, Color -> Resistor
	decode_colors = |first, second, third| {
		ohms = (color_code(first) * 10 + color_code(second)).to_u64() * (10.U64).pow(color_code(third).to_u64())

		if (ohms < 1_000)
			Ohms(ohms.to_dec())
		else if (ohms < 1_000_000)
			Kiloohms(ohms.to_dec() / 1_000)
		else if (ohms < 1_000_000_000)
			Megaohms(ohms.to_dec() / 1_000_000)
		else
			Gigaohms(ohms.to_dec() / 1_000_000_000)
	}

	color_code : Color -> U8
	color_code = |color| {
		match color {
			Black => 0
			Brown => 1
			Red => 2
			Orange => 3
			Yellow => 4
			Green => 5
			Blue => 6
			Violet => 7
			Grey => 8
			White => 9
		}
	}

	is_eq : _
}
