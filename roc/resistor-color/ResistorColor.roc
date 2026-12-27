ResistorColor :: {}.{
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

	color_code : Color -> U8
	color_code = |color| {
		(colors.find_first_index(|c| c == color) ?? 0).to_u8_wrap()
	}

	colors : List(Color)
	colors = [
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
}
