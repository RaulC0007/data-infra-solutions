largest_series_product <- function(digits, span) {
  if (!is.character(digits) || length(digits) != 1L) {
    stop("digits must be a single character string.")
  }

  chars <- strsplit(digits, "", fixed = TRUE)[[1L]]
  n <- length(chars)

  if (span < 0L || span > n) {
    stop("span must be between 0 and the length of digits.")
  }

  if (n > 0L && any(!grepl("^[0-9]$", chars))) {
    stop("digits must contain only numeric characters.")
  }

  if (span == 0L) {
    return(1)
  }

  nums <- as.numeric(chars)
  max_product <- 0

  for (i in seq_len(n - span + 1L)) {
    window_prod <- prod(nums[i:(i + span - 1L)])
    if (window_prod > max_product) {
      max_product <- window_prod
    }
  }

  max_product
}
