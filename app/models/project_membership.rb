class ProjectMembership < ApplicationRecord
  belongs_to :project
  belongs_to :user

  enum role: { viewer: 0, member: 1, admin: 2 }

  validates :role, presence: true
  validates :user_id, uniqueness: { scope: :project_id, message: "is already a member of this project" }
end