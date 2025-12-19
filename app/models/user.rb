class User < ApplicationRecord
  has_secure_password
  has_many :orders,dependent: :destroy

  enum :role, {customer: 0,admin: 1, driver: 2}
  validates :email,presence: true, uniqueness: true
  validates :role,presence: true

end
