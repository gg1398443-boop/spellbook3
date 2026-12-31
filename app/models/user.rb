class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :friendships
  has_many :friends, through: :friendships

  has_many :received_requests, foreign_key: "receiver_id", class_name: "Request"
  has_many :sent_requests, foreign_key: "requestor_id", class_name: "Request"

  has_many :posts

  has_many :likes, dependent: :destroy

  has_many :comments, dependent: :destroy
end
