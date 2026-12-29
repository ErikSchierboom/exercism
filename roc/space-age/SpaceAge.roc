SpaceAge :: {}.{
	Planet := [
		Mercury,
		Venus,
		Earth,
		Mars,
		Jupiter,
		Saturn,
		Uranus,
		Neptune,
	]

	age : Planet, Dec -> Dec
	age = |planet, seconds| {
		earth_seconds = seconds / 31_557_600
		match planet {
			Mercury => earth_seconds / 0.2408467
			Venus => earth_seconds / 0.61519726
			Earth => earth_seconds
			Mars => earth_seconds / 1.8808158
			Jupiter => earth_seconds / 11.862615
			Saturn => earth_seconds / 29.447498
			Uranus => earth_seconds / 84.016846
			Neptune => earth_seconds / 164.79132
		}
	}
}
