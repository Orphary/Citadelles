class Player < ApplicationRecord
  belongs_to :game
  belongs_to :character, optional: true
  has_many :player_bat_cards
  has_many :bat_cards, through: :player_bat_cards
end
