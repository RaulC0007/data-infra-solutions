recite <- function(start_verse, end_verse) {
  # Define the subjects for each verse
  subjects <- c(
    "the house that Jack built",
    "the malt",
    "the rat",
    "the cat",
    "the dog",
    "the cow with the crumpled horn",
    "the maiden all forlorn",
    "the man all tattered and torn",
    "the priest all shaven and shorn",
    "the rooster that crowed in the morn",
    "the farmer sowing his corn",
    "the horse and the hound and the horn"
  )
  
  # Define the actions that connect the subjects (index 1 is empty as it's the base)
  actions <- c(
    "",
    "lay in",
    "ate",
    "killed",
    "worried",
    "tossed",
    "milked",
    "kissed",
    "married",
    "woke",
    "kept",
    "belonged to"
  )
  
  # Pre-allocate the character vector for the verses
  verses <- character(end_verse - start_verse + 1)
  
  for (idx in seq_along(verses)) {
    v <- start_verse + idx - 1
    
    if (v == 1) {
      verses[idx] <- "This is the house that Jack built."
    } else {
      # Start building the verse from the newest subject
      parts <- paste0("This is ", subjects[v])
      
      # Iterate backwards through the previous subjects and actions
      for (i in v:2) {
        parts <- paste0(parts, " that ", actions[i], " ", subjects[i-1])
      }
      
      # Append the final period
      verses[idx] <- paste0(parts, ".")
    }
  }
  
  return(verses)
}