# This class creates a Connect Four board
class Board
  attr_reader :grid

  def initialize
    @grid = [
      [nil, nil, nil, nil, nil, nil],
      [nil, nil, nil, nil, nil, nil],
      [nil, nil, nil, nil, nil, nil],
      [nil, nil, nil, nil, nil, nil],
      [nil, nil, nil, nil, nil, nil],
      [nil, nil, nil, nil, nil, nil],
      [nil, nil, nil, nil, nil, nil]
    ]
  end

  def place(piece, column)
    return nil unless grid[column-1][5].nil?

    grid[column-1].each_with_index do |value, row|
      grid[column-1][row] = piece if value.nil?
    end
    piece
  end
end