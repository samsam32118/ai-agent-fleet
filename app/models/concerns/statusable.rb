module Statusable
  extend ActiveSupport::Concern

  class_methods do
    def define_statuses(*statuses)
      const_set :STATUSES, statuses
      enum status: statuses.to_h { |s| [s, s.to_s] }
      
      validates :status, presence: true
    end
  end

  def active?
    status == 'active'
  end

  def inactive?
    status == 'inactive'
  end
end