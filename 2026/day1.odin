package aoc


import "core:fmt"
import "core:os"
import "core:strings"
import "core:strconv"
import "core:slice"
import "utils"

main :: proc() {
	it, err := utils.read_input(1)
	if err != nil {
		fmt.eprintfln("Failed reading day 1 input: %v", err)
		os.exit(1)
	}
	defer delete(it)

	lines := strings.count(it, "\n")

	ids := make([]int, lines)
	defer delete(ids)

	freq: map[int]int
	defer delete(freq)

	i := 0
	for line in strings.split_lines_iterator(&it) {
		n, ok := strconv.parse_int(line)
		if !ok do continue
		ids[i] = n
		i += 1
		freq[n] += 1
	}

	entries, _ := slice.map_entries(freq)
	defer delete(entries)

	slice.sort_by(entries ,proc(a, b: slice.Map_Entry(int, int)) -> bool {
		return a.value > b.value
	})

	final := entries[:min(3, len(entries))]
	fmt.println((final[0].key * final[1].key * final[2].key))
}
