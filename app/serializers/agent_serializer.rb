class AgentSerializer < ActiveModel::Serializer
  attributes :id, :name, :description, :agent_type, :status, :health_status,
             :capabilities, :configuration, :metadata, :created_at, :updated_at

  has_many :fleets, serializer: FleetSerializer

  def created_at
    object.created_at&.iso8601
  end

  def updated_at
    object.updated_at&.iso8601
  end
end