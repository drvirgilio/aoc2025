import "data/day01.txt" as data : Str
example = "L68\nL30\nR48\nL5\nR60\nL55\nL1\nL99\nR14\nL82"

parse : Str -> List(I64)
parse = |input| {
	input
		.trim()
		.split_on("\n")
		.map(
			|cmd| {
				dir_byte = cmd
					.to_utf8()
					.get(0) ?? crash "empty line"

				dir : I64
				dir = match dir_byte {
					'R' => 1
					'L' => -1
					_ => crash "invalid direction"
				}

				num_str : Str
				num_str = cmd
					.to_utf8()
					.drop_first(1)
					|> Str.from_utf8 ?? crash "impossible"

				num : I64
				num = num_str
					|> I64.from_str ?? crash "invalid number"
				dir * num
			},
		)
}

part1 = |input| {
	var $position = 50
	var $count : U64
	var $count = 0
	for cmd in parse(input) {
		$position = ($position + cmd).mod_by(100)
		if $position == 0 {
			$count = $count + 1
		}
	}
	$count.to_str()
}

part2 = |input| {
	var $position : I64
	var $position = 50
	var $total : U64
	var $total = 0
	for cmd in parse(input) {
		for _ in 0..<cmd.abs() {
			if cmd.is_negative() {
				$position = $position - 1
			} else if cmd.is_positive() {
				$position = $position + 1
			} else {
				crash "impossible"
			}

			$position = $position.mod_by(100)
			if $position == 0 {
				$total = $total + 1
			}
		}
	}
	$total.to_str()
}

main! = |_args| {
	e1 = part1(example)
	p1 = part1(data)
	e2 = part2(example)
	p2 = part2(data)

	expect e1 == "3"
	expect p1 == "1132"
	expect e2 == "6"
	expect p2 == "6623"

	echo!("part1\n")
	echo!("example: ")
	echo!(e1)
	echo!("\nanswer:  ")
	echo!(p1)
	echo!("\n\n")

	echo!("part2\n")
	echo!("example: ")
	echo!(e2)
	echo!("\nanswer:  ")
	echo!(p2)
	echo!("\n\n")

	Ok({})
}
