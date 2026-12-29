package isbnverifier

func IsValidISBN(isbn string) bool {
	var digits []int
	pos := 0
	
	for _, ch := range isbn {
		if ch == '-' {
			continue
		}
		
		if pos < 9 {
			// First 9 positions must be digits 0-9
			if ch >= '0' && ch <= '9' {
				digits = append(digits, int(ch-'0'))
			} else {
				return false
			}
		} else if pos == 9 {
			// Last position can be digit 0-9 or 'X' (representing 10)
			if ch >= '0' && ch <= '9' {
				digits = append(digits, int(ch-'0'))
			} else if ch == 'X' {
				digits = append(digits, 10)
			} else {
				return false
			}
		} else {
			// More than 10 valid characters
			return false
		}
		pos++
	}
	
	// Must have exactly 10 digits
	if len(digits) != 10 {
		return false
	}
	
	// Calculate checksum using the formula:
	// (d₁ * 10 + d₂ * 9 + d₃ * 8 + ... + d₁₀ * 1) mod 11 == 0
	sum := 0
	for i, d := range digits {
		sum += d * (10 - i)
	}
	
	return sum%11 == 0
}