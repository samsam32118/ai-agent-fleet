class ApplicationController < ActionController::Base
  before_action :authenticate_user!
  before_action :set_current_organization

  private

  def set_current_organization
    @current_organization = current_user&.organization
  end

  def current_organization
    @current_organization
  end
  helper_method :current_organization

  def authorize_admin!
    unless current_user&.admin?
      redirect_to root_path, alert: "You are not authorized to perform this action."
    end
  end
end