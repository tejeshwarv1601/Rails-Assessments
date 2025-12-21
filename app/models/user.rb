class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
      :recoverable, :rememberable, :validatable
  has_many :orders,dependent: :destroy

  enum :role, {customer: 0,admin: 1, store_owner: 2}
  validates :role,presence: true

end
