# This class creates a player to play Connect Four
class Player
  attr_reader :id

  def initialize(id)
    @id = id
  end

  def verify_input
    # Gets the input from the player in a private method player_input, verifies the input is valid
    number = player_input
    return number.to_i if number.match?(/^[1-7]$/)
  end

  private

  def player_input
    puts "Player #{id}, pick a column, 1-7"
    gets.chomp
  end
end