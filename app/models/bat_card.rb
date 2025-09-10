class BatCard < ApplicationRecord
  has_many :player_bat_cards
  has_many :players, through: :player_bat_cards
end
