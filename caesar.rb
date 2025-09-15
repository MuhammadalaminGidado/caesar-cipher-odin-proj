def caesar_cipher(str, shift)
  shift = shift % 26  # ensure wrap-around for large shifts

  str.chars.map do |char|
    if char =~ /[A-Z]/
      # Uppercase letter
      (((char.ord - 'A'.ord + shift) % 26) + 'A'.ord).chr
    elsif char =~ /[a-z]/
      # Lowercase letter
      (((char.ord - 'a'.ord + shift) % 26) + 'a'.ord).chr
    else
      # Non-letter character remains unchanged
      char
    end
  end.join
end

puts caesar_cipher("This is a string", 25)
