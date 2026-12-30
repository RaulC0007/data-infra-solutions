pub struct Triangle {
    sides: [u64; 3],
}

impl Triangle {
    pub fn build(sides: [u64; 3]) -> Option<Triangle> {
        let mut s = sides;
        // Sort the sides so that s[0] <= s[1] <= s[2]
        s.sort_unstable();
        
        // 1. All sides must be strictly greater than 0
        if s[0] == 0 {
            return None;
        }
        
        // 2. Triangle inequality: a + b >= c
        // We rearrange this to: c - b <= a to completely avoid u64 overflow 
        // that could happen if we did s[0] + s[1] >= s[2]
        if s[2] - s[1] > s[0] {
            return None;
        }
        
        Some(Triangle { sides: s })
    }

    pub fn is_equilateral(&self) -> bool {
        // Since the array is sorted, if the smallest equals the largest, all are equal
        self.sides[0] == self.sides[2]
    }

    pub fn is_scalene(&self) -> bool {
        // All three sides must be different from each other
        self.sides[0] != self.sides[1] && self.sides[1] != self.sides[2]
    }

    pub fn is_isosceles(&self) -> bool {
        // At least two sides must be equal
        self.sides[0] == self.sides[1] || self.sides[1] == self.sides[2]
    }
}