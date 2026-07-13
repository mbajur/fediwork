class ProfilePolicy < ApplicationPolicy
  def edit?
    user.present? && record.user == user
  end
end
