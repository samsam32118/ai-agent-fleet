module MultiTenant
  extend ActiveSupport::Concern

  included do
    belongs_to :organization
    
    default_scope { where(organization_id: Organization.current_id) }
    
    before_validation :set_organization
    
    def set_organization
      self.organization_id ||= Organization.current_id
    end
  end

  class_methods do
    def with_organization(organization)
      Organization.current_id = organization.id
      result = yield
      Organization.current_id = nil
      result
    end
  end
end