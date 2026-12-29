anagram <- function(subject, candidates) {
  normalize_key <- function(word) {
    chars <- strsplit(tolower(word), "", fixed = TRUE)[[1L]]
    paste(sort(chars), collapse = "")
  }

  subject_lower <- tolower(subject)
  subject_key <- normalize_key(subject_lower)

  matches <- candidates[vapply(candidates, function(candidate) {
    candidate_lower <- tolower(candidate)
    if (candidate_lower == subject_lower) {
      return(FALSE)
    }
    normalize_key(candidate_lower) == subject_key
  }, logical(1L))]

  if (length(matches) == 0L) c() else unname(matches)
}
