# Execution records for agent tasks
class Run < ApplicationRecord
  belongs_to :agent
  belongs_to :initiated_by, class_name: 'User'
  has_many :run_logs

  enum :status, { 
    pending: "pending", 
    running: "running", 
    completed: "completed", 
    failed: "failed", 
    cancelled: "cancelled" 
  }

  validates :task_type, presence: true

  # Store input/output as JSON
  store_accessor :input_data
  store_accessor :output_data
  store_accessor :metrics
  store_accessor :error_details
  store_accessor :tags

  scope :recent, -> { order(created_at: :desc) }
  scope :completed, -> { where(status: :completed) }
  scope :failed, -> { where(status: :failed) }
  scope :by_agent, ->(agent) { where(agent: agent) }

  def start!
    update!(status: :running, started_at: Time.current)
  end

  def complete!(output_data = {}, metrics = {})
    update!(
      status: :completed,
      output_data: output_data,
      metrics: metrics,
      completed_at: Time.current,
      duration_ms: calculate_duration
    )
  end

  def fail!(error_details = {})
    update!(
      status: :failed,
      error_details: error_details,
      completed_at: Time.current,
      duration_ms: calculate_duration
    )
  end

  def cancel!
    update!(status: :cancelled, completed_at: Time.current)
  end

  def duration_seconds
    duration_ms&.fdiv(1000)
  end

  private

  def calculate_duration
    return nil unless started_at && completed_at
    ((completed_at - started_at) * 1000).to_i
  end
end