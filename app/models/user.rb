class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :omniauthable, omniauth_providers: [ :github ]

  has_many :friendships
  has_many :friends, through: :friendships

  has_many :received_requests, foreign_key: "receiver_id", class_name: "Request"
  has_many :sent_requests, foreign_key: "requestor_id", class_name: "Request"

  has_many :posts

  has_many :likes, dependent: :destroy

  has_many :comments, dependent: :destroy

  def self.from_omniauth(access_token)
      data = access_token.info
      user = User.where(email: data["email"]).first

      unless user
          user = User.create(
             # add new data via here such as the image url
             email: data["email"],
             password: Devise.friendly_token[0, 20]
          )
      end
      user
  end
end
