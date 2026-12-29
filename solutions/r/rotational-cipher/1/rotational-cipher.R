rotate <- function(text, key) {
  shift <- as.integer(key) %% 26L
  lower <- letters
  upper <- LETTERS

  shift_word <- function(word) {
    chars <- strsplit(word, "", fixed = TRUE)[[1L]]
    out <- vapply(chars, function(ch) {
      idx_l <- match(ch, lower, nomatch = 0L)
      if (idx_l > 0L) {
        return(lower[[((idx_l - 1L + shift) %% 26L) + 1L]])
      }
      idx_u <- match(ch, upper, nomatch = 0L)
      if (idx_u > 0L) {
        return(upper[[((idx_u - 1L + shift) %% 26L) + 1L]])
      }
      ch
    }, character(1L))
    paste(out, collapse = "")
  }

  vapply(text, shift_word, character(1L), USE.NAMES = FALSE)
}
