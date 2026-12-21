pascals_triangle <- function(n) {
  if (n < 0L) {
    stop("n must be a non-negative integer.")
  }

  if (n == 0L) {
    return(list())
  }

  triangle <- vector("list", n)
  triangle[[1L]] <- 1

  if (n >= 2L) {
    for (row in 2:n) {
      prev <- triangle[[row - 1L]]
      triangle[[row]] <- c(1, prev[-length(prev)] + prev[-1L], 1)
    }
  }

  triangle
}
