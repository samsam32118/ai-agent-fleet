# Junction table for Fleet-Agent many-to-many relationship
class FleetAgent < ApplicationRecord
  belongs_to :fleet
  belongs_to :agent
  belongs_to :added_by, class_name: 'User', optional: true

  enum :role, { 
    primary: "primary", 
    secondary: "secondary", 
    backup: "backup" 
  }

  validates :fleet_id, uniqueness: { scope: :agent_id }
end