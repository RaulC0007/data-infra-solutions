package largestseriesproduct

import "errors"

func LargestSeriesProduct(digits string, span int) (int64, error) {
	// 1. Validate span against string length
	if span < 0 {
		return 0, errors.New("span must not be negative")
	}
	if span > len(digits) {
		return 0, errors.New("span must be smaller than string length")
	}

	// 2. Edge case: span of 0 returns the multiplicative identity (1)
	if span == 0 {
		return 1, nil
	}

	// 3. Convert string to a slice of int64, validating that all chars are digits
	nums := make([]int64, len(digits))
	for i, ch := range digits {
		if ch < '0' || ch > '9' {
			return 0, errors.New("digits input must only contain digits")
		}
		nums[i] = int64(ch - '0')
	}

	// 4. Slide a window of size `span` across the digits, tracking the max product
	var maxProduct int64
	for i := 0; i <= len(nums)-span; i++ {
		var product int64 = 1
		for j := i; j < i+span; j++ {
			product *= nums[j]
		}
		if product > maxProduct {
			maxProduct = product
		}
	}

	return maxProduct, nil
}