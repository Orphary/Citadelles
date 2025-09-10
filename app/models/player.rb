class Player < ApplicationRecord
  belongs_to :game
  belongs_to :character, optional: true
  has_many :player_bat_cards
  has_many :bat_cards, through: :player_bat_cards
  has_many :player_cities
  has_many :built_cards, through: :player_cities, source: :bat_cards
end
