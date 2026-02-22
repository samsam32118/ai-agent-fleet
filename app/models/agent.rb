# Individual AI agents with metadata and capabilities
class Agent < ApplicationRecord
  belongs_to :organization

  has_many :fleet_agents
  has_many :fleets, through: :fleet_agents
  has_many :agent_assignments
  has_many :assigned_users, through: :agent_assignments, source: :user
  has_many :runs
  has_many :agent_policies
  has_many :policies, through: :agent_policies

  enum :status, { 
    active: "active", 
    inactive: "inactive", 
    maintenance: "maintenance", 
    error: "error" 
  }

  enum :health_status, { 
    healthy: "healthy", 
    degraded: "degraded", 
    unhealthy: "unhealthy", 
    unknown: "unknown" 
  }

  validates :name, presence: true
  validates :agent_type, presence: true

  # Store capabilities as JSON array
  # Example: ["text", "code", "vision", "tools"]
  store_accessor :capabilities

  # Store configuration as JSON hash
  # Example: { "model" => "gpt-4", "temperature" => 0.7 }
  store_accessor :configuration

  # Store metadata as JSON hash
  # Example: { "version" => "1.0.0", "deployment" => "aws" }
  store_accessor :metadata

  scope :active, -> { where(status: :active) }
  scope :healthy, -> { where(health_status: :healthy) }
  scope :by_type, ->(type) { where(agent_type: type) }

  def update_health!(new_status)
    update!(health_status: new_status, last_ping_at: Time.current)
  end

  def healthy?
    health_status == "healthy"
  end

  def needs_attention?
    health_status.in?(["degraded", "unhealthy"]) || status.in?(["error", "maintenance"])
  end

  def capability_list
    capabilities.is_a?(Array) ? capabilities : []
  end

  def has_capability?(capability)
    capability_list.include?(capability.to_s)
  end
end