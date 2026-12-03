import "data/day02.txt" as data : Str
example = "11-22,95-115,998-1012,1188511880-1188511890,222220-222224,1698522-1698528,446443-446449,38593856-38593862,565653-565659,824824821-824824827,2121212118-2121212124"

debug = |a| {
	dbg a
	a
}

parse = |input| {
	input
		.trim()
		.split_on(",")
		.map_try(
			|s| {
				ss = s.split_on("-")
				fst : U64
				fst = ss
					.get(0)?
					|> U64.from_str()?
				snd = ss
					.get(1)?
					|> U64.from_str()?
				Ok((fst, snd))
			},
		)
}

part1 = |input| {
	ranges = parse(input)?
	var $sum = 0
	for (fst, snd) in ranges {
		var $count = 0
		for n in fst..=snd {
			digits = n
				.to_str()
				.to_utf8()
				.map(|c| c - '0')
			if digits.len().is_even() {
				mid = digits.len() / 2
				left = digits.sublist({ start: 0, len: mid })
				right = digits.sublist({ start: mid, len: mid })
				eq_list = List.map2(
					left,
					right,
					|a, b| {
						a == b
					},
				)
				eq = eq_list.fold(
					True,
					|state, item| {
						state and item
					},
				)
				if eq {
					$sum = $sum + n
					# dbg n
				}
				$count = $count + 1
			}
		}
		# dbg "----"
	}

	# dbg thing

	Ok($sum.to_str())
}

part2 = |input| {
	ranges = parse(input)?
	var $sum = 0
	for (fst, snd) in ranges {
		# dbg "----------------------"
		# dbg (fst, snd)
		for n in fst..=snd {
			digits = n
				.to_str()
				.to_utf8()
				.map(|c| c - '0')
			# m is number of sublists
			# e.g. 123_123_123 is 123123123 split into m=3 sublists
			var $has_repeats = False
			for m in 2..=digits.len() {
				# test if digit string can be split into m evenly
				if digits.len().mod_by(m) == 0 {
					# create sublists
					sec_len = digits.len() / m
					var $sections = []
					for i in 0..<m {
						section = digits.sublist({ start: i * sec_len, len: sec_len })
						$sections = $sections.append(section)
					}
					# dbg $sections
					left_sec = $sections.get(0)?
					all_eq = $sections.fold(
						True,
						|state, sec| {
							state and (left_sec == sec)
						},
					)
					if all_eq {
						# dbg $sections
						$has_repeats = True
						break
					}
				}
			}
			if $has_repeats {
				$sum = $sum + n
			}
		}
		# dbg "----"
	}

	# dbg thing

	Ok($sum.to_str())
}

main! = |_args| {
	e1 = part1(example)?
	p1 = part1(data)?
	e2 = part2(example)?
	p2 = part2(data)?

	expect e1 == "1227775554"
	expect p1 == "28844599675"
	expect e2 == "4174379265"
	expect p2 == "48778605167"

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
