package highscores

import "sort"

// HighScores manages a list of game scores.
type HighScores struct {
	scores []int
}

// NewHighScores returns a new HighScores object.
// We make a copy of the input slice to prevent external code from 
// accidentally mutating the internal state of our object.
func NewHighScores(scores []int) *HighScores {
	s := make([]int, len(scores))
	copy(s, scores)
	return &HighScores{scores: s}
}

// Scores returns all the scores.
func (s *HighScores) Scores() []int {
	return s.scores
}

// Latest returns the latest (last) score.
func (s *HighScores) Latest() int {
	return s.scores[len(s.scores)-1]
}

// PersonalBest returns the best (highest) score.
func (s *HighScores) PersonalBest() int {
	best := s.scores[0]
	for _, score := range s.scores {
		if score > best {
			best = score
		}
	}
	return best
}

// TopThree returns the top three scores in descending order.
func (s *HighScores) TopThree() []int {
	// Create a copy of the scores so we don't mutate the original order
	sorted := make([]int, len(s.scores))
	copy(sorted, s.scores)
	
	// Sort the copy in descending order
	sort.Slice(sorted, func(i, j int) bool {
		return sorted[i] > sorted[j]
	})
	
	// Return up to the top 3 scores
	if len(sorted) > 3 {
		return sorted[:3]
	}
	return sorted
}