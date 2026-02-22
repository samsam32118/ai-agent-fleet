# Groups of agents for coordinated management
class Fleet < ApplicationRecord
  belongs_to :organization

  has_many :fleet_agents
  has_many :agents, through: :fleet_agents
  has_many :fleet_memberships
  has_many :users, through: :fleet_memberships
  has_many :fleet_policies
  has_many :policies, through: :fleet_policies

  enum :fleet_type, { 
    production: "production", 
    staging: "staging", 
    development: "development", 
    test: "test" 
  }

  enum :status, { 
    active: "active", 
    inactive: "inactive", 
    maintenance: "maintenance" 
  }

  validates :name, presence: true
  validates :fleet_type, presence: true

  # Store configuration as JSON hash
  store_accessor :configuration

  scope :active, -> { where(status: :active) }
  scope :production, -> { where(fleet_type: :production) }

  def add_agent!(agent, role: "primary", added_by: nil)
    fleet_agents.create!(
      agent: agent,
      role: role,
      added_by: added_by
    )
  end

  def remove_agent!(agent)
    fleet_agents.where(agent: agent).destroy_all
  end

  def active_agents
    agents.where(status: :active)
  end

  def healthy?
    active_agents.all?(&:healthy?)
  end

  def agent_count
    agents.count
  end
end