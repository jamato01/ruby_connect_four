require_relative '../lib/player.rb'

describe Player do
  subject(:player) { described_class.new('X') }
  describe '#initialize' do
    # Only sets instance variables, no tests needed
  end

  describe '#verify_input' do
    context 'when given a valid input as an argument' do
      it 'returns valid input' do
        valid_input = '6'
        allow(player).to receive(:player_input).and_return(valid_input)
        verified_input = player.verify_input
        expect(verified_input).to eq(6)
      end
    end

    context 'when given an invalid input as an argument' do
      it 'returns nil' do
        invalid_input = '8'
        allow(player).to receive(:player_input).and_return(invalid_input)
        unverified_inpute = player.verify_input
        expect(unverified_inpute).to be_nil
      end
    end
  end

  describe '#player_input' do
    # Private class, do not test
  end
end