class Project < ApplicationRecord
  belongs_to :user
  has_many :project_memberships, dependent: :destroy
  has_many :members, through: :project_memberships, source: :user

  enum status: {active: 0, completed: 1, archived: 2}

  validates :title , presence: true, length: {minimum: 3 , maximum: 200}
  validates :description, length: { maximum: 1000 }, allow_blank: true
  scope :recent, -> { order(updated_at: :desc) }
end