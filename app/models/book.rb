class Book < ApplicationRecord
  # belongs_to :author

  has_many :mysteries, dependent: :destroy


  validates :title, presence: true, length: { maximum: 100 }
  validates :description, presence: true, length: { maximum: 500 }
  validates :author, presence: true
  validates :price, presence: true, numericality: { greater_than: 0 }
end
