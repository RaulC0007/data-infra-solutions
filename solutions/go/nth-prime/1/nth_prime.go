package nthprime

import "errors"

// Nth returns the nth prime number. An error must be returned if the nth prime number can't be calculated ('n' is equal or less than zero)
func Nth(n int) (int, error) {
	if n < 1 {
		return 0, errors.New("n must be a positive integer greater than or equal to 1")
	}

	primes := make([]int, 0, n)
	primes = append(primes, 2)

	candidate := 3
	for len(primes) < n {
		isPrime := true
		for _, p := range primes {
			if p*p > candidate {
				break
			}
			if candidate%p == 0 {
				isPrime = false
				break
			}
		}

		if isPrime {
			primes = append(primes, candidate)
		}

		candidate += 2
	}

	return primes[n-1], nil
}
