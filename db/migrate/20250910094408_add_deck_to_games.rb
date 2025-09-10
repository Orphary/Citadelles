class AddDeckToGames < ActiveRecord::Migration[7.1]
  def change
    add_column :games, :deck, :jsonb
  end
end
