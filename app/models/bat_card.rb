class BatCard < ApplicationRecord
  has_many :player_bat_cards
  has_many :players_with_cards, through: :player_bat_cards, source: :player
  has_many :player_cities
  has_many :players_with_cities, through: :player_cities, source: :player
end
