# Caesar Cipher
# Y luego que?

def move_letter_to(number, letter)
  #ranges minusculas 97 - 122
  # I did not know this kind of problem existed before
  # becouse I did not go to school to take this clases.
  # But now I know the answer!
  # Not yet a perfect answer haha but a better idea
  case letter.ord
  in 97..122
    my_position = letter.ord - 97
    sum = my_position + number
    new_position = (sum % 26) + 97
    return new_position.chr
  in 65..90
    my_position = letter.ord - 65
    sum = my_position + number
    new_position = (sum % 26) + 65
    return new_position.chr
  else
    return letter
  end
end

def caesar_cipher(message, number)
  message_array = message.chars

  message_array.map! do |leter|
    move_letter_to(number, leter)
  end
  # puts message_array.join
  return message_array.join
end

caesar_cipher("What a string!", 5)
