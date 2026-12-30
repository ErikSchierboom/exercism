Robot := { x : I64, y : I64, direction : Direction }.{
	Direction : [North, East, South, West]

	InitState := { x : I64 ?? 0, y : I64 ?? 0, direction : Direction ?? North }

	create : InitState -> Robot
	create = |{ x, y, direction }| {
		Robot.{ x, y, direction }
	}

	move : Robot, Str -> Robot
	move = |robot, instructions| {
		instructions
			|> Str.to_utf8
			|> List.fold(
				robot,
				|current_robot, c| {
					match c {
						'R' => move_right(current_robot)
						'L' => move_left(current_robot)
						'A' => advance(current_robot)
						_ => current_robot
					}
				},
			)
	}

	move_right : Robot -> Robot
	move_right = |robot| {
		match robot.direction {
			North => { ..robot, direction: East }
			South => { ..robot, direction: West }
			East => { ..robot, direction: South }
			West => { ..robot, direction: North }
		}
	}

	move_left : Robot -> Robot
	move_left = |robot| {
		match robot.direction {
			North => { ..robot, direction: West }
			South => { ..robot, direction: East }
			East => { ..robot, direction: North }
			West => { ..robot, direction: South }
		}
	}

	advance : Robot -> Robot
	advance = |robot| {
		match robot.direction {
			North => { ..robot, y: robot.y + 1 }
			South => { ..robot, y: robot.y - 1 }
			East => { ..robot, x: robot.x + 1 }
			West => { ..robot, x: robot.x - 1 }
		}
	}

	is_eq : _
}
