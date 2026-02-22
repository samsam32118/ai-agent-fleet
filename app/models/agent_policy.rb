# Junction table for Agent-Policy many-to-many relationship
class AgentPolicy < ApplicationRecord
  belongs_to :agent
  belongs_to :policy

  validates :agent_id, uniqueness: { scope: :policy_id }
end