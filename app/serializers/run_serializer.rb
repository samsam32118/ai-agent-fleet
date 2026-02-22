class RunSerializer < ActiveModel::Serializer
  attributes :id, :status, :task_type, :input_data, :output_data,
             :metrics, :error_details, :started_at, :completed_at,
             :duration_ms, :cost_cents, :tags, :created_at

  belongs_to :agent, serializer: AgentSerializer
  belongs_to :initiated_by, serializer: UserSerializer

  def started_at
    object.started_at&.iso8601
  end

  def completed_at
    object.completed_at&.iso8601
  end

  def created_at
    object.created_at&.iso8601
  end
end