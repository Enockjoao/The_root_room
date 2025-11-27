class Author < ApplicationRecord
  belongs_to :user, optional: true
  has_many :books, dependent: :destroy

  validates :name, presence: true
  validates :bio, length: { maximum: 1000 }, allow_blank: true
end
