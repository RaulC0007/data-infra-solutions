roman <- function(arabic) {
  # Define the values and their corresponding Roman numeral strings, 
  # ordered from largest to smallest (including the subtraction cases).
  values <- c(1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1)
  numerals <- c("M", "CM", "D", "CD", "C", "XC", "L", "XL", "X", "IX", "V", "IV", "I")
  
  parts <- character()
  
  # Iterate through each value
  for (i in seq_along(values)) {
    # Integer division gives us how many times the current value fits into the number
    count <- arabic %/% values[i]
    
    if (count > 0) {
      # Repeat the numeral string 'count' times and add it to our parts vector
      parts <- c(parts, rep(numerals[i], count))
      # Update the number to the remainder
      arabic <- arabic %% values[i]
    }
  }
  
  # Collapse the vector of strings into a single string
  paste(parts, collapse = "")
}