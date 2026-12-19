generate_key <- function() {
  # R has a built-in vector 'letters' containing "a" through "z".
  # We sample 100 letters with replacement and collapse them into a single string.
  paste(sample(letters, 100, replace = TRUE), collapse = "")
}

encode <- function(plaintext, key) {
  # Convert characters to 0-25 integer indices (e.g., 'a' -> 0, 'b' -> 1)
  p_int <- utf8ToInt(plaintext) - utf8ToInt("a")
  k_int <- utf8ToInt(key) - utf8ToInt("a")
  
  # Cycle the key to match the exact length of the plaintext
  k_int <- rep(k_int, length.out = length(p_int))
  
  # Shift forward and wrap around using modulo 26
  encoded_int <- (p_int + k_int) %% 26
  
  # Convert back to ASCII and then to a string
  intToUtf8(encoded_int + utf8ToInt("a"))
}

decode <- function(ciphertext, key) {
  c_int <- utf8ToInt(ciphertext) - utf8ToInt("a")
  k_int <- utf8ToInt(key) - utf8ToInt("a")
  
  # Cycle the key to match the exact length of the ciphertext
  k_int <- rep(k_int, length.out = length(c_int))
  
  # Shift backward. R's modulo operator handles negative numbers perfectly 
  # (e.g., -1 %% 26 == 25), so the wrap-around is seamless.
  decoded_int <- (c_int - k_int) %% 26
  
  intToUtf8(decoded_int + utf8ToInt("a"))
}