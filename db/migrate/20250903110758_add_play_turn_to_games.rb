class AddPlayTurnToGames < ActiveRecord::Migration[7.1]
  def change
    add_column :games, :current_character_order, :integer
    add_column :games, :phase, :string
  end
end
