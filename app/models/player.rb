class Player < ApplicationRecord
  belongs_to :game
  belongs_to :character, optional: true
end
