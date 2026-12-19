recite <- function(begin_idx, end_idx) {
  animals <- c("fly", "spider", "bird", "cat", "dog", "goat", "cow", "horse")
  
  reactions <- c(
    "",
    "It wriggled and jiggled and tickled inside her.",
    "How absurd to swallow a bird!",
    "Imagine that, to swallow a cat!",
    "What a hog, to swallow a dog!",
    "Just opened her throat and swallowed a goat!",
    "I don't know how she swallowed a cow!",
    "She's dead, of course!"
  )
  
  swallowed <- c(
    "I don't know why she swallowed the fly. Perhaps she'll die.",
    "She swallowed the spider to catch the fly.",
    "She swallowed the bird to catch the spider that wriggled and jiggled and tickled inside her.",
    "She swallowed the cat to catch the bird.",
    "She swallowed the dog to catch the cat.",
    "She swallowed the goat to catch the dog.",
    "She swallowed the cow to catch the goat."
  )
  
  verses <- character()
  
  for (v in begin_idx:end_idx) {
    # Add an empty line between verses
    if (length(verses) > 0) {
      verses <- c(verses, "")
    }
    
    # First line of the verse
    verses <- c(verses, paste0("I know an old lady who swallowed a ", animals[v], "."))
    
    # The horse verse is a special case that ends immediately
    if (v == 8) {
      verses <- c(verses, reactions[8])
    } else {
      # Add the unique reaction for verses 2 through 7
      if (v > 1) {
        verses <- c(verses, reactions[v])
      }
      # Add the cumulative "swallowed" lines in reverse order, ending with the fly
      verses <- c(verses, swallowed[v:1])
    }
  }
  
  return(verses)
}