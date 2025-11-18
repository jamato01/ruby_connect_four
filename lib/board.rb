# This class creates a Connect Four board
class Board
  attr_reader :grid

  def initialize
    @grid = [
      [nil, nil, nil, nil, nil, nil, nil],
      [nil, nil, nil, nil, nil, nil, nil],
      [nil, nil, nil, nil, nil, nil, nil],
      [nil, nil, nil, nil, nil, nil, nil],
      [nil, nil, nil, nil, nil, nil, nil],
      [nil, nil, nil, nil, nil, nil, nil]
    ]
  end

  def place(piece, column)
    column_index = column - 1
    5.downto(0) do |row_index|
      if grid[row_index][column_index].nil?
        grid[row_index][column_index] = piece
        return piece
      end
    end
    nil
  end

  def to_s
    puts (1..7).to_a.join(' ')
    grid.each do |column|
      puts "|#{column.join('|')}|"
    end
    puts '-' * (7 * 2 + 1)
  end
end