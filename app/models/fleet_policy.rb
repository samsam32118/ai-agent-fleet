# Junction table for Fleet-Policy many-to-many relationship
class FleetPolicy < ApplicationRecord
  belongs_to :fleet
  belongs_to :policy

  validates :fleet_id, uniqueness: { scope: :policy_id }
end