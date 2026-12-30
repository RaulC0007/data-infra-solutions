use std::collections::{HashSet, VecDeque};

#[derive(PartialEq, Eq, Debug)]
pub enum Bucket {
    One,
    Two,
}

/// A struct to hold your results in.
#[derive(PartialEq, Eq, Debug)]
pub struct BucketStats {
    /// The total number of "moves" it should take to reach the desired number of liters, including
    /// the first fill.
    pub moves: u8,
    /// Which bucket should end up with the desired number of liters? (Either "one" or "two")
    pub goal_bucket: Bucket,
    /// How many liters are left in the other bucket?
    pub other_bucket: u8,
}

/// Solve the bucket problem
pub fn solve(
    capacity_1: u8,
    capacity_2: u8,
    goal: u8,
    start_bucket: &Bucket,
) -> Option<BucketStats> {
    // If the goal is larger than both buckets, it's impossible to reach.
    if goal > capacity_1 && goal > capacity_2 {
        return None;
    }

    // Determine the starting state and the forbidden state based on the rules.
    let (start_state, forbidden_state) = match start_bucket {
        Bucket::One => ((capacity_1, 0), (0, capacity_2)),
        Bucket::Two => ((0, capacity_2), (capacity_1, 0)),
    };

    let mut queue = VecDeque::new();
    queue.push_back((start_state.0, start_state.1, 1u8));

    let mut visited = HashSet::new();
    visited.insert(start_state);

    while let Some((b1, b2, moves)) = queue.pop_front() {
        // Check if we've reached the goal in either bucket
        if b1 == goal {
            return Some(BucketStats {
                moves,
                goal_bucket: Bucket::One,
                other_bucket: b2,
            });
        }
        if b2 == goal {
            return Some(BucketStats {
                moves,
                goal_bucket: Bucket::Two,
                other_bucket: b1,
            });
        }

        let mut next_states = Vec::new();

        // 1. Fill bucket 1
        if b1 < capacity_1 {
            next_states.push((capacity_1, b2));
        }
        // 2. Fill bucket 2
        if b2 < capacity_2 {
            next_states.push((b1, capacity_2));
        }
        // 3. Empty bucket 1
        if b1 > 0 {
            next_states.push((0, b2));
        }
        // 4. Empty bucket 2
        if b2 > 0 {
            next_states.push((b1, 0));
        }
        // 5. Pour bucket 1 into bucket 2
        if b1 > 0 && b2 < capacity_2 {
            let amount = b1.min(capacity_2 - b2);
            next_states.push((b1 - amount, b2 + amount));
        }
        // 6. Pour bucket 2 into bucket 1
        if b2 > 0 && b1 < capacity_1 {
            let amount = b2.min(capacity_1 - b1);
            next_states.push((b1 + amount, b2 - amount));
        }

        // Process valid next states
        for next_state in next_states {
            if next_state != forbidden_state && !visited.contains(&next_state) {
                visited.insert(next_state);
                queue.push_back((next_state.0, next_state.1, moves + 1));
            }
        }
    }

    // If the queue is exhausted and the goal wasn't reached, it's impossible.
    None
}