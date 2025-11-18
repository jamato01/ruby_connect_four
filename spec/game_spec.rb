require_relative '../lib/game.rb'

describe Game do
  describe '#initialize' do
    # Only sets instance variables, no need to test
  end

  describe '#game_start' do
    # Script method, no need to test
  end

  describe '#turn_order' do
    # Script method, no need to test
  end

  describe '#player_turn' do
    let (:any_player) { double('any_player') }
    let (:any_board) { double('any_board') }
    subject(:game_turn) { described_class.new(any_player, any_player, any_board) }

    context 'when the input to the board is valid' do
      before do
        allow(any_player).to receive(:verify_input)
        allow(any_player).to receive(:id)
        allow(any_board).to receive(:place).and_return('X')
      end
      it 'stops the loop and does not displays the error message' do
        expect(game_turn).not_to receive(:puts).with('Invalid input!')
        game_turn.player_turn(any_player)
      end
    end

    context 'when the input to the board is invalid once, then valid' do
      before do
        allow(any_player).to receive(:verify_input)
        allow(any_player).to receive(:id)
        allow(any_board).to receive(:place).and_return(nil, 'X')
      end
      it 'runs the loop once and displays the error message once' do
        
        expect(game_turn).to receive(:puts).with('Invalid input!').once
        game_turn.player_turn(any_player)
      end
    end

    context 'when the input to the board is invalid twice, then valid' do
      before do
        allow(any_player).to receive(:verify_input)
        allow(any_player).to receive(:id)
        allow(any_board).to receive(:place).and_return(nil, nil, 'X')
      end
      it 'runs the loop once and displays the error message once' do
        
        expect(game_turn).to receive(:puts).with('Invalid input!').twice
        game_turn.player_turn(any_player)
      end
    end
  end

  describe '#game_win?' do

  end

  describe '#game_tie?' do
    
  end
end