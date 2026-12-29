sieve <- function(limit) {
  if (limit < 2L) {
    return(c())
  }

  is_prime <- rep(TRUE, limit)
  is_prime[1L] <- FALSE

  p <- 2L
  while (p * p <= limit) {
    if (is_prime[p]) {
      multiples <- seq.int(from = p * p, to = limit, by = p)
      is_prime[multiples] <- FALSE
    }
    p <- p + 1L
  }

  which(is_prime)
}
