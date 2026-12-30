pub fn primes_up_to(upper_bound: u64) -> Vec<u64> {
    // Edge case: no primes less than 2
    if upper_bound < 2 {
        return Vec::new();
    }

    let limit = upper_bound as usize;
    // Create a boolean vector where index represents the number.
    // true means "is prime", false means "is not prime".
    let mut is_prime = vec![true; limit + 1];

    let mut p = 2;
    // We only need to check up to the square root of the upper_bound
    while p * p <= limit {
        if is_prime[p] {
            // Mark all multiples of p starting from p * p
            let mut multiple = p * p;
            while multiple <= limit {
                is_prime[multiple] = false;
                multiple += p; // Repeated addition as specified
            }
        }
        p += 1;
    }

    // Collect all indices that are still marked as true (primes)
    is_prime
        .into_iter()
        .enumerate()
        .skip(2) // Skip 0 and 1, as they are not prime
        .filter_map(|(i, is_p)| if is_p { Some(i as u64) } else { None })
        .collect()
}