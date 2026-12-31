class Post < ApplicationRecord
  belongs_to :user
  has_many :likes, dependent: :destroy
  has_many :comments, dependent: :destroy

  validates :title, presence: true, length: { minimum: 2, maximum: 50 }
  validates :content, presence: true, length: { minimum: 10, maximum: 3000 }
end
