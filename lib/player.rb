# This class creates a player to play Connect Four
class Player
  attr_reader :name, :player_id

  def initialize(name, player_id)
    @name = name
    @player_id = player_id
  end

  def player_turn
    loop do
      guess = verify_input(player_input)
      return guess if guess
      
      puts "Invalid input!"
    end
  end

  def verify_input(number)
    return number if number.match?(/^[1-7]$/)
  end

  private

  def player_input
    puts "Pick a column, 1-7"
    gets.chomp
  end
end