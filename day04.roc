import "data/day04.txt" as data : Str
example =
	\\..@@.@@@@.
	\\@@@.@.@.@@
	\\@@@@@.@.@@
	\\@.@@@@..@.
	\\@@.@@@@.@@
	\\.@@@@@@@.@
	\\.@.@.@.@@@
	\\@.@@@.@@@@
	\\.@@@@@@@@.
	\\@.@.@@@.@.

# Grids must have at least 1 cell and rows are all same width
# Use verify() to ensure these properties are true
Grid := { list : List(List(Bool)) }.{
	# Iterates through coordinates
	iter : Grid -> Iter((U64, U64))
	iter = |grid| Iter.custom(
		(1, 1),
		Err(Unknown),
		|(x, y)| {
			if y + 1 >= grid.height() {
				Err(NoMore)
			} else {
				if x + 2 >= grid.width() {
					Ok(((x, y), (1, y + 1)))
				} else {
					Ok(((x, y), (x + 1, y)))
				}
			}
		},
	)

	parse : Str -> Try(Grid, _)
	parse = |input| {
		outer : List(List(Bool))
		outer = input
			.trim()
			.split_on("\n")
			.map_try(
				|s| {
					inner : List(Bool)
					inner = s
						.to_utf8()
						.map_try(
							|c| {
								if (c == '.') Ok(False)
								else if (c == '@') Ok(True)
								else Err(UnrecognizedCharacter)
							},
						)?
					Ok(inner.append(False).prepend(False))
				},
			)?

		first = outer.first()?
		w = first.len()
		list_false : List(Bool)
		list_false = List.repeat(False, w)
		result = outer.prepend(list_false).append(list_false)

		Ok({ list: result })
	}

	verify : Grid -> Try({}, _)
	verify = |grid| {
		first = grid.list.first() ?? return Err(GridHeightZero)
		w = first.len()

		if (w == 0) return Err(GridWidthZero)

		# verify row lengths
		for row in grid.list {
			if (row.len() != w) return Err(GridWidthMismatch)
		}

		Ok({})
	}

	# only call after grid has been verified
	width : Grid -> U64
	width = |grid| {
		row = grid.list.first() ?? crash "Invalid Grid"
		row.len()
	}

	# only call after grid has been verified
	height : Grid -> U64
	height = |grid| grid.list.len()

	cell : Grid, U64, U64 -> Try(Bool, [OutOfBounds])
	cell = |grid, x, y| {
		row = grid.list.get(y)?
		row.get(x)
	}
}

part1 : Str -> Try(Str, _)
part1 = |input| {
	grid : Grid
	grid = Grid.parse(input)?
	grid.verify()?

	var $total : U64
	var $total = 0
	for (x, y) in grid {
		curr = grid.cell(x, y)?

		# count also includes current cell
		var $count : U64
		var $count = 0
		for xx in x - 1..=x + 1 {
			for yy in y - 1..=y + 1 {
				if grid.cell(xx, yy)? {
					$count = $count + 1
				}
			}
		}
		if curr and $count <= 4 {
			$total = $total + 1
		}

		# dbg "${x.to_str()} ${y.to_str()} ${if (curr) "@" else "."} ${if ($count < 4) "x" else ""}"
	}

	Ok($total.to_str())
}

part2 : Str -> Try(Str, _)
part2 = |input| {
	Ok("-")
}

main! = |_args| {
	e1 = part1(example)?
	# expect e1 == "13"
	# echo!(e1)
	# echo!("\n")

	p1 = part1(data)?
	expect p1 == "1460"
	echo!(p1)
	echo!("\n")

	# e2 = part2(example)?
	# expect e2 == Ok("43")
	# echo!(e2)
	# echo!("\n")

	# p2 = part2(data)?
	# expect p2 == "9243"
	# echo!(p2)
	# echo!("\n")

	Ok({})
}
