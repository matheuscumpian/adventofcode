package aoc


import "core:fmt"
import "core:os"
import "core:strings"
import "core:strconv"
import "core:slice"
import "utils"

Grid :: []string

is_tree :: proc(g: Grid, x, y: int) -> bool {
	return g[y][x] == '#'
}

main :: proc() {
	data, err := utils.read_input(3)
	if err != nil {
		fmt.eprintfln("Failed reading day 1 input: %v", err)
		os.exit(1)
	}
	defer delete(data)

	grid := Grid(strings.split_lines(strings.trim_space(string(data))))
	defer delete(grid)

	h := len(grid)
	w := len(grid[0])

	squares := 0
	for y in 0..<h do for x in 0..<w {
		if !is_tree(grid, x, y) do continue

		max_k := min(h - y, w - x)
		for k in 1..<max_k {
			if is_tree(grid, x, y) && is_tree(grid, x + k, y) && is_tree(grid, x, y + k) && is_tree(grid, x+k, y+k) {
				squares += 1
			}
		}
	}

	fmt.println(squares)

}
