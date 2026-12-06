package aoc

import "utils"
import "core:fmt"
import "core:os"
import "core:strings"

Waypoint :: enum u8 {
	RED = 1,
	ORANGE,
	YELLOW,
	GREEN,
	BLUE,
	VIOLET
}

Parse_Error :: enum {
	None,
	Unknown_Waypoint,
}

FIRST_POS :: Waypoint.RED
LAST_POS :: Waypoint.VIOLET


parse_waypoint :: proc(v: rune) -> (w: Waypoint, err: Parse_Error) {
	switch v {
	case 'r': return .RED, nil
	case 'o': return .ORANGE, nil
	case 'y': return .YELLOW, nil
	case 'g': return .GREEN, nil
	case 'b': return .BLUE, nil
	case 'v': return .VIOLET, nil
	}

	return {}, .Unknown_Waypoint
}

// obbvb

main :: proc() {
	input, err := utils.read_input(2)
	if err != nil {
		fmt.eprintfln("Failed reading day 2 input: %v", err)
		os.exit(1)
	}

	distance := 0
	current_pos := FIRST_POS
	for c in strings.trim_space(input) {
		wp, err := parse_waypoint(c)
		if err != nil {
			fmt.eprintfln("Cannot parse waypoint %w: %v", c, err)
			os.exit(1)
		}

		local_distance := 0
		wp_v := int(wp)
		cp_v := int(current_pos)

		if cp_v >= wp_v {
			local_distance += abs(cp_v - int(LAST_POS)) + 1
			cp_v = int(FIRST_POS)
		}

		local_distance += abs(wp_v - cp_v)

		current_pos = wp
		distance += local_distance
		fmt.println(local_distance)
	}

	fmt.println(distance)

}
