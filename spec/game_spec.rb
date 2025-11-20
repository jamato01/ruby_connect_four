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
    let (:win_player) { double('win_player') }
    let (:win_board) { double('win_board') }
    subject(:win_game) { described_class.new(win_player, win_player, win_board) }

    context 'when the game is won in a single column' do
      before do
        allow(win_game).to receive(:last_move).and_return({ player_piece: 'X', row: 2, column: 1 })
        column_grid  = Array.new(6) { Array.new(7, ' ') }
        column_grid[5][1] = 'X'
        column_grid[4][1] = 'X'
        column_grid[3][1] = 'X'
        column_grid[2][1] = 'X'
        column_grid[5][2] = 'O'
        column_grid[4][2] = 'O'
        column_grid[3][2] = 'O'
        allow(win_board).to receive(:grid).and_return(column_grid)
      end

      it 'returns true' do
        expect(win_game.game_win?).to be true
      end
    end

    context 'when the game is won in a single row' do
      before do
        allow(win_game).to receive(:last_move).and_return({ player_piece: 'X', row: 5, column: 3 })
        row_grid  = Array.new(6) { Array.new(7, ' ') }
        row_grid[5][0] = 'X'
        row_grid[5][1] = 'X'
        row_grid[5][2] = 'X'
        row_grid[5][3] = 'X'
        row_grid[5][4] = 'O'
        row_grid[5][5] = 'O'
        row_grid[5][6] = 'O'
        allow(win_board).to receive(:grid).and_return(row_grid)
      end

      it 'returns true' do
        expect(win_game.game_win?).to be true
      end
    end

    context 'when the game is won by a down-left diagonal' do
      before do
        allow(win_game).to receive(:last_move).and_return({ player_piece: 'O', row: 3, column: 1 })
        left_diagonal_grid  = Array.new(6) { Array.new(7, ' ') }
        left_diagonal_grid[5][0] = 'X'
        left_diagonal_grid[4][0] = 'X'
        left_diagonal_grid[4][1] = 'X'
        left_diagonal_grid[3][2] = 'X'
        left_diagonal_grid[5][2] = 'X'
        left_diagonal_grid[4][3] = 'X'
        left_diagonal_grid[5][1] = 'O'
        left_diagonal_grid[3][0] = 'O'
        left_diagonal_grid[2][0] = 'O'
        left_diagonal_grid[3][1] = 'O'
        left_diagonal_grid[4][2] = 'O'
        left_diagonal_grid[5][3] = 'O'
        allow(win_board).to receive(:grid).and_return(left_diagonal_grid)
      end

      it 'returns true' do
        expect(win_game.game_win?).to be true
      end
    end

    context 'when the game is won by a up-right diagonal' do
      before do
        allow(win_game).to receive(:last_move).and_return({ player_piece: 'X', row: 2, column: 3 })
        right_diagonal_grid  = Array.new(6) { Array.new(7, ' ') }
        right_diagonal_grid[5][0] = 'X'
        right_diagonal_grid[4][0] = 'X'
        right_diagonal_grid[4][1] = 'X'
        right_diagonal_grid[3][2] = 'X'
        right_diagonal_grid[2][3] = 'X'
        right_diagonal_grid[5][4] = 'X'
        right_diagonal_grid[4][4] = 'X'
        right_diagonal_grid[5][1] = 'O'
        right_diagonal_grid[5][2] = 'O'
        right_diagonal_grid[4][2] = 'O'
        right_diagonal_grid[5][3] = 'O'
        right_diagonal_grid[4][3] = 'O'
        right_diagonal_grid[3][3] = 'O'
        allow(win_board).to receive(:grid).and_return(right_diagonal_grid)
      end

      it 'returns true' do
        expect(win_game.game_win?).to be true
      end
    end

    context 'when the game is not won' do
      before do
        allow(win_game).to receive(:last_move).and_return({ player_piece: 'X', row: 5, column: 0 })
        empty_grid = Array.new(6) { Array.new(7, ' ') }
        empty_grid[5][0] = 'X'
        allow(win_board).to receive(:grid).and_return(empty_grid)
      end

      it 'returns false' do
        expect(win_game.game_win?).to be false
      end
    end

    context 'when the game is not won and the board is full' do
      before do
        allow(win_game).to receive(:last_move).and_return({ player_piece: 'X', row: 0, column: 0 })
        full_grid = [
          ['X','O','X','O','X','O','X'],
          ['X','O','X','O','X','O','X'],
          ['O','X','O','X','O','X','O'],
          ['O','X','O','X','O','X','O'],
          ['X','O','X','O','X','O','X'],
          ['X','O','X','O','X','O','X']
        ]
        allow(win_board).to receive(:grid).and_return(full_grid)
      end

      it 'returns false' do
        expect(win_game.game_win?).to be false
      end
    end
  end

  describe '#game_tie?' do
    let (:tie_player) { double('tie_player') }
    let (:tie_board) { double('tie_board') }
    subject(:tie_game) { described_class.new(tie_player, tie_player, tie_board) }

    context 'when the game is not won and the board is full' do
      before do
        allow(tie_game).to receive(:last_move).and_return({ player_piece: 'X', row: 0, column: 0 })
        full_grid = [
          ['X','O','X','O','X','O','X'],
          ['X','O','X','O','X','O','X'],
          ['O','X','O','X','O','X','O'],
          ['O','X','O','X','O','X','O'],
          ['X','O','X','O','X','O','X'],
          ['X','O','X','O','X','O','X']
        ]
        allow(tie_board).to receive(:grid).and_return(full_grid)
      end

      it 'returns true' do
        expect(tie_game.game_tie?).to be true
      end
    end

    context 'when the game board is not full' do
      before do
        allow(tie_game).to receive(:last_move).and_return({ player_piece: 'X', row: 0, column: 0 })
        not_full_grid = [
          ['X', ' ','X','O','X','O','X'],
          ['X','O','X','O','X','O','X'],
          ['O','X','O','X','O','X','O'],
          ['O','X','O','X','O','X','O'],
          ['X','O','X','O','X','O','X'],
          ['X','O','X','O','X','O','X']
        ]
        allow(tie_board).to receive(:grid).and_return(not_full_grid)
      end

      it 'returns false' do
        expect(tie_game.game_tie?).to be false
      end
    end
  end

  describe '#final_message' do
    let (:final_player) { double('final_player') }
    let (:final_board) { double('final_board') }
    subject(:final_game) { described_class.new(final_player, final_player, final_board) }
    context 'When X wins the game' do
      before do
        allow(final_game).to receive(:last_move).and_return({ player_piece: 'X', row: 0, column: 0 })
        allow(final_game).to receive(:game_win?).and_return(true)
      end

      it 'outputs correct phrase' do
        x_win_phrase = "Congratulations! Player X wins the game.\n"
        expect { final_game.final_message }.to output(x_win_phrase).to_stdout
      end
    end

    context 'When O wins the game' do
      before do
        allow(final_game).to receive(:last_move).and_return({ player_piece: 'O', row: 0, column: 0 })
        allow(final_game).to receive(:game_win?).and_return(true)
      end

      it 'outputs correct phrase' do
        o_win_phrase = "Congratulations! Player O wins the game.\n"
        expect { final_game.final_message }.to output(o_win_phrase).to_stdout
      end
    end

    context 'When the game is tied' do
      before do
        allow(final_game).to receive(:game_win?).and_return(false)
      end

      it 'outputs correct phrase' do
        tie_phrase = "The game is tied!\n"
        expect { final_game.final_message }.to output(tie_phrase).to_stdout
      end
    end
  end
end