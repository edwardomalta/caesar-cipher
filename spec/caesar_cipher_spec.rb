require_relative "../caesar_cipher"

describe '#move_letter_to' do
  context 'when giving a smal positive number N' do
    it 'returns a letter N positions ahead' do
      original_letter = 'a'
      smal_positive_number = 2
      new_letter = move_letter_to(smal_positive_number, original_letter) 
      expect(new_letter).to eq('c')
    end

    it 'returns a letter N positions ahead in mayus' do
      original_letter = 'A'
      smal_positive_number = 2
      new_letter = move_letter_to(smal_positive_number, original_letter)
      expect(new_letter).to eq('C')
    end
  end

  context 'when giving a big positive number N' do
    it 'returns a letter N positions ahead' do
      original_letter = 'n'
      big_positive_number = 100
      new_letter = move_letter_to(big_positive_number, original_letter)
      expect(new_letter).to eq('j')
    end
    
    it 'returns a letter N positions ahead in MAYUS' do
      original_letter = 'N'
      big_positive_number = 100
      new_letter = move_letter_to(big_positive_number, original_letter)
      expect(new_letter).to eq('J')
    end
  end

  context "when a char is not a letter" do
    it "returns the symbol unchanged" do
      original_letter = '?'
      new_letter = move_letter_to(52, original_letter)
      expect(new_letter).to eq('?')
    end
  end
end

describe "#cesar_cipher" do
  context "when 5 is the number of positions" do
    it "returns 'bmfy' to 'what'" do
      message = "what"
      result = caesar_cipher(message, 5)
      expect(result).to eq('bmfy')
    end
  end
end
