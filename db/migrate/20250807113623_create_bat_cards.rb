class CreateBatCards < ActiveRecord::Migration[7.1]
  def change
    create_table :bat_cards do |t|
      t.string :name
      t.integer :cost
      t.string :type

      t.timestamps
    end
  end
end
