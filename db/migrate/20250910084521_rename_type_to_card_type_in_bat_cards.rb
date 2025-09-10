class RenameTypeToCardTypeInBatCards < ActiveRecord::Migration[7.1]
  def change
    rename_column :bat_cards, :type, :card_type
  end
end
