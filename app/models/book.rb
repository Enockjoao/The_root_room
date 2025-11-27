class Book < ApplicationRecord
  belongs_to :author
  has_many :mysteries, dependent: :destroy

  validates :autor, presence: true
  validates :title, presence: true, length: { maximum: 100 }
  validates :description, presence: true, length: { maximum: 500 }
end
