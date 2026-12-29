package listops

// IntList is an abstraction of a list of integers which we can define methods on
type IntList []int

func (s IntList) Foldl(fn func(int, int) int, initial int) int {
	acc := initial
	for _, v := range s {
		acc = fn(acc, v)
	}
	return acc
}

func (s IntList) Foldr(fn func(int, int) int, initial int) int {
	acc := initial
	for i := s.Length() - 1; i >= 0; i-- {
		acc = fn(s[i], acc)
	}
	return acc
}

func (s IntList) Filter(fn func(int) bool) IntList {
	result := make(IntList, 0)
	for _, v := range s {
		if fn(v) {
			result = append(result, v)
		}
	}
	return result
}

func (s IntList) Length() int {
	count := 0
	for range s {
		count++
	}
	return count
}

func (s IntList) Map(fn func(int) int) IntList {
	n := s.Length()
	result := make(IntList, n)
	for i, v := range s {
		result[i] = fn(v)
	}
	return result
}

func (s IntList) Reverse() IntList {
	n := s.Length()
	result := make(IntList, n)
	for i, v := range s {
		result[n-1-i] = v
	}
	return result
}

func (s IntList) Append(lst IntList) IntList {
	n1 := s.Length()
	n2 := lst.Length()
	result := make(IntList, n1+n2)
	for i, v := range s {
		result[i] = v
	}
	for i, v := range lst {
		result[n1+i] = v
	}
	return result
}

func (s IntList) Concat(lists []IntList) IntList {
	result := s.Reverse().Reverse()
	for _, lst := range lists {
		result = result.Append(lst)
	}
	return result
}
