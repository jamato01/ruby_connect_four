require_relative '../lib/board.rb'

describe Board do
  describe '#initialize' do
    # Only sets instance variables, no need to test
  end

  describe '#place' do
    context 'when there are no pieces in the row' do
      subject(:empty_board) { described_class.new }

      it 'places the piece in the bottom row' do
        empty_board.place(1, 4)
        expect(empty_board.grid[3][0]).to eq(1)
      end

      it 'returns the player id' do
        expect(empty_board.place(1, 4)).to eq(1)
      end
    end

    context 'when there is already pieces in that column' do
      subject(:column_board) { described_class.new }

      before do
        column_grid = [
          [nil, nil, nil, nil, nil, nil],
          [nil, nil, nil, nil, nil, nil],
          [nil, nil, nil, nil, nil, nil],
          [1, 2, nil, nil, nil, nil],
          [nil, nil, nil, nil, nil, nil],
          [nil, nil, nil, nil, nil, nil],
          [nil, nil, nil, nil, nil, nil]
        ]
        column_board.instance_variable_set(:@grid, column_grid)
      end
      it 'places the piece on top of the column' do
        column_board.place(1, 4)
        expect(column_board.grid[3][2]).to eq(1)
      end

      it 'returns the player id' do
        expect(column_board.place(1, 4)).to eq(1)
      end
    end

    context 'when the column is completely full' do
      subject(:full_board) { described_class.new }

      before do
        full_grid = [
          [nil, nil, nil, nil, nil, nil],
          [nil, nil, nil, nil, nil, nil],
          [nil, nil, nil, nil, nil, nil],
          [1, 2, 1, 2, 1, 2],
          [nil, nil, nil, nil, nil, nil],
          [nil, nil, nil, nil, nil, nil],
          [nil, nil, nil, nil, nil, nil]
        ]
        full_board.instance_variable_set(:@grid, full_grid)
      end

      it 'does not update the board' do
        full_grid = [
          [nil, nil, nil, nil, nil, nil],
          [nil, nil, nil, nil, nil, nil],
          [nil, nil, nil, nil, nil, nil],
          [1, 2, 1, 2, 1, 2],
          [nil, nil, nil, nil, nil, nil],
          [nil, nil, nil, nil, nil, nil],
          [nil, nil, nil, nil, nil, nil]
        ]
        full_board.place(1, 4)
        expect(full_board.grid).to eq(full_grid)
      end

      it 'returns nil' do
        expect(full_board.place(1, 4)).to be_nil
      end
    end

  end
end