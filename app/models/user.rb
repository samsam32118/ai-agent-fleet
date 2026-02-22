# Operators who manage and monitor agent fleets
class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  belongs_to :organization

  has_many :fleet_memberships
  has_many :fleets, through: :fleet_memberships
  has_many :agent_assignments
  has_many :agents, through: :agent_assignments
  has_many :runs, foreign_key: :initiated_by_id

  enum :role, { admin: "admin", operator: "operator", viewer: "viewer" }
  enum :status, { active: "active", inactive: "inactive", suspended: "suspended" }

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :role, presence: true

  def admin?
    role == "admin"
  end

  def operator?
    role == "operator"
  end

  def viewer?
    role == "viewer"
  end

  def can_manage_agents?
    admin? || operator?
  end

  def can_execute_runs?
    admin? || operator?
  end
end