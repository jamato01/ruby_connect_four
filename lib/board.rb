# This class creates a Connect Four board
class Board
  attr_reader :grid

  def initialize
    # Board is a 6x7 grid of spaces
    @grid = Array.new(6) { Array.new(7, ' ') }
  end

  def place(piece, column)
    return nil if column.nil?

    column_index = column - 1

    # Places piece in bottom of grid in selected column
    5.downto(0) do |row_index|
      if grid[row_index][column_index] == ' '
        grid[row_index][column_index] = piece
        return { player_piece: piece, row: row_index, column: column_index }
      end
    end
    nil
  end

  def to_s
    puts "\n"
    puts (1..7).to_a.join(' ')
    grid.each do |column|
      puts "|#{column.join('|')}|"
    end
    puts '-' * (7 * 2 + 1)
  end
end