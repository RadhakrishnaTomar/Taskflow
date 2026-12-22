class ProjectPolicy < ApplicationPolicy
  def index?
    true
  end

  def show?
    membership.present?
  end

  def create?
    true
  end

  def update?
    membership&.admin?
  end

  def destroy?
    membership&.admin?
  end

  def invite_member?
    membership&.admin?
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      scope.joins(:project_memberships).where(project_memberships: { user_id: user.id })
    end
  end

  private

  def membership
    @membership ||= record.project_memberships.find_by(user_id: user.id)
  end
end