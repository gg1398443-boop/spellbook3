class User < ApplicationRecord
  include Gravtastic
  gravtastic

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
        p data

      unless user
          user = User.create(
             # add new data via here such as the image url
             email: data["email"],
             profile_url: data["image"],
             password: Devise.friendly_token[0, 20]
          )
      end
      user
  end

  after_create do |user|
    UserMailer.with(user: user).welcome_email.deliver_later
  end
end
