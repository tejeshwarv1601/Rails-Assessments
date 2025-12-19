class Store < ApplicationRecord
  has_many :products, dependent: :destroy

  validates :name, :address, :contact, presence: true
end
