# Rules and constraints for agent behavior
class Policy < ApplicationRecord
  belongs_to :organization

  has_many :agent_policies
  has_many :agents, through: :agent_policies
  has_many :fleet_policies
  has_many :fleets, through: :fleet_policies
  has_many :policy_violations

  enum :policy_type, { 
    security: "security", 
    resource: "resource", 
    behavior: "behavior", 
    compliance: "compliance" 
  }

  enum :enforcement_level, { 
    advisory: "advisory", 
    warning: "warning", 
    blocking: "blocking" 
  }

  enum :status, { 
    active: "active", 
    inactive: "inactive", 
    draft: "draft" 
  }

  validates :name, presence: true
  validates :policy_type, presence: true

  # Store rules as JSON
  store_accessor :rules

  scope :active, -> { where(status: :active) }
  scope :blocking, -> { where(enforcement_level: :blocking) }

  def blocking?
    enforcement_level == "blocking"
  end

  def advisory?
    enforcement_level == "advisory"
  end

  def evaluate!(context = {})
    # Evaluate policy rules against given context
    # Returns true if passes, false if violates
    PolicyEvaluator.new(self, context).evaluate
  end
end