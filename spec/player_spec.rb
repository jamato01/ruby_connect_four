require_relative '../lib/player.rb'

describe Player do
  subject(:player) { described_class.new('Jarrett', 1) }
  describe '#initialize' do
    # Only sets instance variables, no tests needed
  end

  describe '#verify_input' do
    context 'when given a valid input as an argument' do
      it 'returns valid input' do
        valid_input = '6'
        verified_input = player.verify_input(valid_input)
        expect(verified_input).to eq('6')
      end
    end

    context 'when given an invalid input as an argument' do
      it 'returns nil' do
        invalid_input = '8'
        unverified_inpute = player.verify_input(invalid_input)
        expect(unverified_inpute).to be_nil
      end
    end
  end

  describe '#player_input' do
    # Private class, do not test
  end
end