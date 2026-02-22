# Junction table for Fleet-User many-to-many relationship
class FleetMembership < ApplicationRecord
  belongs_to :fleet
  belongs_to :user

  enum :role, { 
    manager: "manager", 
    operator: "operator", 
    viewer: "viewer" 
  }

  # Store permissions as JSON hash
  store_accessor :permissions

  validates :fleet_id, uniqueness: { scope: :user_id }
end