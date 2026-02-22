# Junction table for Agent-User many-to-many relationship
class AgentAssignment < ApplicationRecord
  belongs_to :agent
  belongs_to :user

  enum :role, { 
    owner: "owner", 
    operator: "operator", 
    viewer: "viewer" 
  }

  validates :agent_id, uniqueness: { scope: :user_id }
end