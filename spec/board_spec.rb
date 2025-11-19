require_relative '../lib/board.rb'

describe Board do
  describe '#initialize' do
    # Only sets instance variables, no need to test
  end

  describe '#place' do
    context 'when the input is nil' do
      subject(:nil_board) { described_class.new }
      it 'returns nil' do
        expect(nil_board.place('X', nil)).to be_nil
      end
    end
    context 'when there are no pieces in the row' do
      subject(:empty_board) { described_class.new }

      it 'places the piece in the bottom row' do
        empty_board.place('X', 4)
        expect(empty_board.grid[5][3]).to eq('X')
      end

      it 'returns a hash of the placed piece' do
        placed_piece = { player_piece: 'X', row: 5, column: 3 }
        expect(empty_board.place('X', 4)).to eq(placed_piece)
      end
    end

    context 'when there are already pieces in that column' do
      subject(:column_board) { described_class.new }

      before do
        column_grid = Array.new(6) { Array.new(7, ' ') }
        column_grid[5][3] = 'X'
        column_grid[4][3] = 'O'
        column_board.instance_variable_set(:@grid, column_grid)
      end
      it 'places the piece on top of the column' do
        column_board.place('X', 4)
        expect(column_board.grid[3][3]).to eq('X')
      end

      it 'returns a hash of the placed piece' do
        placed_piece = { player_piece: 'X', row: 3, column: 3 }
        expect(column_board.place('X', 4)).to eq(placed_piece)
      end
    end

    context 'when the column is completely full' do
      subject(:full_board) { described_class.new }

      before do
        full_grid = Array.new(6) { Array.new(7, ' ') }
        full_grid[5][3] = 'X'
        full_grid[4][3] = 'O'
        full_grid[3][3] = 'X'
        full_grid[2][3] = 'O'
        full_grid[1][3] = 'X'
        full_grid[0][3] = 'O'
        full_board.instance_variable_set(:@grid, full_grid)
      end

      it 'does not update the board' do
        full_grid = Array.new(6) { Array.new(7, ' ') }
        full_grid[5][3] = 'X'
        full_grid[4][3] = 'O'
        full_grid[3][3] = 'X'
        full_grid[2][3] = 'O'
        full_grid[1][3] = 'X'
        full_grid[0][3] = 'O'
        full_board.place('X', 4)
        expect(full_board.grid).to eq(full_grid)
      end

      it 'returns nil' do
        expect(full_board.place('X', 4)).to be_nil
      end
    end

  end
end