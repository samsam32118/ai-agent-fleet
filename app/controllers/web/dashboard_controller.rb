module Web
  class DashboardController < ApplicationController
    def index
      @agents_count = current_organization.agents.count
      @fleets_count = current_organization.fleets.count
      @runs_count = Run.joins(:agent).where(agents: { organization_id: current_organization.id }).count
      @active_agents = current_organization.agents.active.count
      @healthy_agents = current_organization.agents.healthy.count
      @recent_runs = Run.joins(:agent)
                        .where(agents: { organization_id: current_organization.id })
                        .order(created_at: :desc)
                        .limit(10)
    end
  end
end