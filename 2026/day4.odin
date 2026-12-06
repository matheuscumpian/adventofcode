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
		fmt.eprintfln("Failed reading day 4 input: %v", err)
		os.exit(1)
	}
	defer delete(it)


}
