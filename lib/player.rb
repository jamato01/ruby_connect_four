# This class creates a player to play Connect Four
class Player
  attr_reader :name, :id

  def initialize(id)
    @id = id
  end

  def verify_input
    number = player_input
    return number.to_i if number.match?(/^[1-7]$/)
  end

  private

  def player_input
    puts "Player #{id}, pick a column, 1-7"
    gets.chomp
  end
end