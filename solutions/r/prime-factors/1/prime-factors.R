prime_factors <- function(number) {
  if (!is.numeric(number) || length(number) != 1L || is.na(number) || number < 1) {
    stop("number must be a positive integer.")
  }

  n <- as.numeric(number)
  factors <- NULL  # Changed from numeric(0) to NULL

  while (n %% 2 == 0) {
    factors <- c(factors, 2)
    n <- n %/% 2
  }

  divisor <- 3
  while (divisor * divisor <= n) {
    while (n %% divisor == 0) {
      factors <- c(factors, divisor)
      n <- n %/% divisor
    }
    divisor <- divisor + 2
  }

  if (n > 1) {
    factors <- c(factors, n)
  }

  factors
}