class Friendship < ApplicationRecord
  belongs_to :friend, class_name: "User"
  belongs_to :user

  validate :cannot_befriend_yourself

  def cannot_befriend_yourself
    tip = ", as you cannot befriend youself"
    if self.friend == self.user
      errors.add(:friend, "must be different from user#{tip}")
      errors.add(:user, "must be different from friend#{tip}")
    end
  end

  after_create do |person|
    if Friendship.find_by(friend_id: person.user_id).nil?
      Friendship.create!(user_id: person.friend_id, friend_id: person.user_id)
    end
  end
  after_update do |person|
    reciprocal = Friendship.find_by(friend_id: person.user_id)
    reciprocal.is_pending = self.is_pending unless reciprocal.nil?
  end
  after_destroy do |person|
    reciprocal = Friendship.find_by(friend_id: person.user_id)
    reciprocal.destroy unless reciprocal.nil?
  end
end
