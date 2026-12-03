import "data/day03.txt" as data : Str
example =
	\\987654321111111
	\\811111111111119
	\\234234234234278
	\\818181911112111

parse : Str -> List(List(U8))
parse = |input| {
	input
		.trim()
		.split_on("\n")
		.map(
			|s| {
				s.to_utf8()
					.map(|c| c - '0')
			},
		)
}

# Find the maximum value in the list
# Return the index of the leftmost instance of that value
index_left_max : List(U8) -> Try(U64, _)
index_left_max = |xs| {
	max_value = xs.max()?
	xs.find_first_index(|x| x == max_value)
}

expect index_left_max([5, 2, 3, 8, 4]) == Ok(3)

joltage : List(U8), U64 -> Try(U64, _)
joltage = |line, final_len| {
	var $final = []
	var $lo = 0
	for i in 0..<final_len {
		window = line.sublist({ start: 0, len: line.len() - final_len + i + 1 })
		consider = window.drop_first($lo)
		$final = $final.append(consider.max()?)
		ilm = index_left_max(consider)?
		$lo = $lo + 1 + ilm
	}
	expect $final.len() == final_len
	final = $final
		.map(|d| d + '0')
		|> Str.from_utf8()?
		|> U64.from_str()?
	Ok(final)
}

total_joltage : Str, U64 -> Try(U64, _)
total_joltage = |input, final_len| {
	var $sum = 0
	for line in parse(input) {
		$sum = $sum + joltage(line, final_len)?
	}
	Ok($sum)
}

part1 = |input| {
	total = total_joltage(input, 2)?
	Ok(total.to_str())
}

part2 = |input| {
	total = total_joltage(input, 12)?
	Ok(total.to_str())
}

main! = |_args| {
	e1 = part1(example)?
	p1 = part1(data)?
	e2 = part2(example)?
	p2 = part2(data)?

	expect e1 == "357"
	expect p1 == "17403"
	expect e2 == "3121910778619"
	expect p2 == "173416889848394"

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
