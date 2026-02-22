# Log entries for run execution
class RunLog < ApplicationRecord
  belongs_to :run

  enum :level, { 
    debug: "debug", 
    info: "info", 
    warn: "warn", 
    error: "error" 
  }

  validates :message, presence: true

  # Store metadata as JSON
  store_accessor :metadata

  scope :errors, -> { where(level: :error) }
  scope :warnings, -> { where(level: :warn) }
end