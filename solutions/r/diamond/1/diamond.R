diamond <- function(letter) {
  target <- toupper(letter)
  n <- match(target, LETTERS) - 1L

  if (is.na(n)) {
    stop("Input must be an English letter from A to Z.")
  }

  size <- 2L * n + 1L
  rows <- vapply(seq_len(size) - 1L, function(i) {
    dist <- abs(i - n)
    ch_idx <- n - dist
    ch <- LETTERS[[ch_idx + 1L]]
    outer <- strrep(" ", dist)

    if (ch_idx == 0L) {
      paste0(outer, ch, outer)
    } else {
      inner <- strrep(" ", 2L * ch_idx - 1L)
      paste0(outer, ch, inner, ch, outer)
    }
  }, character(1L))

  paste(rows, collapse = "\n")
}
