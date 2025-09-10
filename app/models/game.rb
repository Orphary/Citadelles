class Game < ApplicationRecord
  has_many :players, dependent: :destroy
  #serialize :deck, JSON
end
