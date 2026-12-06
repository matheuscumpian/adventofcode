package utils

import "core:fmt"
import "core:os"

read_input :: proc(day: int, allocator := context.allocator) -> (input: string, err: os.Error) {
	path := fmt.tprintf("./day_%d.txt", day)
	data := os.read_entire_file(path, allocator) or_return
	return string(data), nil
}
