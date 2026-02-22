# Tenant isolation for enterprise customers
class Organization < ApplicationRecord
  has_many :users
  has_many :agents
  has_many :fleets
  has_many :policies

  enum :status, { active: "active", suspended: "suspended", trial: "trial" }

  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true, format: { with: /\A[a-z0-9-]+\z/ }

  # Thread-safe current organization storage
  class << self
    def current_id=(id)
      Thread.current[:current_organization_id] = id
    end

    def current_id
      Thread.current[:current_organization_id]
    end
  end

  def active?
    status == "active"
  end

  def trial?
    status == "trial"
  end

  def suspended?
    status == "suspended"
  end
end