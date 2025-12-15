# Caesar Cipher

def move_letter_to(number, letter)
  #ranges minusculas 97 - 122
  if letter.ord >= 97 and letter.ord <= 122
    sum = letter.ord + number
    if sum > 122
      sum = sum - 122 + 96
      return sum.chr
    else
      return sum.chr
    end
  end
  #ranges mayusculas 65 - 90
  if letter.ord >= 65 and letter.ord <= 90
    sum = letter.ord + number
    if sum > 90
      sum = sum - 90 + 64
      return sum.chr
    else
      return sum.chr
    end
  end
  #it is not a letter
  return letter
end

def caesar_cipher(message, number)
  message_array = message.chars

  message_array.map! do |leter|
    move_letter_to(number, leter)
  end
  puts message_array.join
  return message_array.join
end

caesar_cipher("What a string!", 5)