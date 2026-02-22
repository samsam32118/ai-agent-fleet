# Records of policy violations
class PolicyViolation < ApplicationRecord
  belongs_to :policy
  belongs_to :agent
  belongs_to :run, optional: true

  enum :severity, { 
    low: "low", 
    medium: "medium", 
    high: "high", 
    critical: "critical" 
  }

  # Store details as JSON
  store_accessor :details

  scope :unresolved, -> { where(resolved: false) }
  scope :critical, -> { where(severity: :critical) }

  def resolve!
    update!(resolved: true, resolved_at: Time.current)
  end
end