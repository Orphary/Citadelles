class PlayerBatCard < ApplicationRecord
  belongs_to :player
  belongs_to :bat_card
end
