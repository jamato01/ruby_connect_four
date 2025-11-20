# This class runs a Connect Four game
class Game
  attr_reader :x_player, :o_player, :board, :current_player

  def initialize(player_one = Player.new('X'), player_two = Player.new('O'), new_board = Board.new)
    @x_player = player_one
    @o_player = player_two
    @current_player = x_player
    @board = new_board
    @last_move = nil
  end

  def game_start
    turn_order until game_win? || game_tie?
    final_message
  end

  def turn_order
    player_turn(current_player)
  end

  def switch_players
    @current_player = current_player == x_player ? o_player : x_player
  end

  def player_turn(player)
    loop do
      board.to_s
      player_input = player.verify_input
      @last_move = board.place(player.id, player_input)
      if @last_move
        switch_players
        break
      end

      puts 'Invalid input!'
    end
  end

  def game_win?
    if horizontal_check || vertical_check || right_diagonal_check || left_diagonal_check
      true
    else
      false
    end
  end

  def horizontal_check
    current_row = @last_move[:row]
    current_piece = @last_move[:player_piece]
    full_row = board.grid[current_row].join
    four_piece = Array.new(4, current_piece).join
    full_row.include?(four_piece)
  end

  def vertical_check
    current_column = @last_move[:column]
    current_piece = @last_move[:player_piece]
    full_column = []
    6.times { |row| full_column << board.grid[row][current_column] }
    full_column = full_column.join
    four_piece = Array.new(4, current_piece).join
    full_column.include?(four_piece)
  end

  def game_tie?
    
  end

  def final_message

  end
end