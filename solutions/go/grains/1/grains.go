package grains

import "errors"

// Square calculates the number of grains on a specific square of the chessboard.
func Square(number int) (uint64, error) {
	if number < 1 || number > 64 {
		return 0, errors.New("square must be between 1 and 64")
	}
	
	// 2^(number-1) can be efficiently calculated using a left bit shift.
	return 1 << (number - 1), nil
}

// Total calculates the total number of grains on the entire 64-square chessboard.
func Total() uint64 {
	// The sum of 2^0 + 2^1 + ... + 2^63 is exactly 2^64 - 1.
	// In Go, this is the maximum possible value for a uint64, 
	// which can be elegantly represented by flipping all bits of 0.
	return ^uint64(0)
}