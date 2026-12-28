// Package gigasecond provides a function to add a gigasecond to a given time.
package gigasecond

import "time"

// AddGigasecond adds one gigasecond (10^9 seconds) to the given time.
func AddGigasecond(t time.Time) time.Time {
	return t.Add(1e9 * time.Second)
}