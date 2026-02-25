class Restaurant < ApplicationRecord
    CATEGORIES = %w[
    italian japanese chinese mexican french indian american cafe dessert belgian ].freeze

  validates :name, :address, :category, presence: true
  validates :category, presence: true, inclusion: { in: CATEGORIES }

  has_many :reviews, dependent: :destroy
end
