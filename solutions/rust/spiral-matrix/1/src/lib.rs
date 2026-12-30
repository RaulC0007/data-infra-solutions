pub fn spiral_matrix(size: u32) -> Vec<Vec<u32>> {
    if size == 0 {
        return Vec::new();
    }

    let n = size as usize;
    let mut matrix = vec![vec![0; n]; n];

    // Use isize for boundaries to safely handle decrements below 0 without underflow
    let mut top: isize = 0;
    let mut bottom: isize = n as isize - 1;
    let mut left: isize = 0;
    let mut right: isize = n as isize - 1;

    let mut num = 1;

    while top <= bottom && left <= right {
        // 1. Traverse right along the top row
        for i in left..=right {
            matrix[top as usize][i as usize] = num;
            num += 1;
        }
        top += 1;

        // 2. Traverse down along the right column
        for i in top..=bottom {
            matrix[i as usize][right as usize] = num;
            num += 1;
        }
        right -= 1;

        // 3. Traverse left along the bottom row
        if top <= bottom {
            for i in (left..=right).rev() {
                matrix[bottom as usize][i as usize] = num;
                num += 1;
            }
            bottom -= 1;
        }

        // 4. Traverse up along the left column
        if left <= right {
            for i in (top..=bottom).rev() {
                matrix[i as usize][left as usize] = num;
                num += 1;
            }
            left += 1;
        }
    }

    matrix
}