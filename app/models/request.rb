class Request < ApplicationRecord
  belongs_to :requestor, class_name: "User"
  belongs_to :receiver, class_name: "User"

  validate :cannot_request_yourself

  def cannot_request_yourself
    tip = ", as you cannot request youself"
    if self.requestor == self.receiver
      errors.add(:requestor, "must be different from receiver#{tip}")
      errors.add(:receiver, "must be different from requestor#{tip}")
    end
  end
end
