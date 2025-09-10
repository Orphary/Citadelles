class CreatePlayerCities < ActiveRecord::Migration[7.1]
  def change
    create_table :player_cities do |t|
      t.references :player, null: false, foreign_key: true
      t.references :bat_card, null: false, foreign_key: true

      t.timestamps
    end
  end
end
