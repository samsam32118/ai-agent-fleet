module Web
  class AgentsController < ApplicationController
    before_action :set_agent, only: [:show, :edit, :update, :destroy]

    def index
      @agents = current_organization.agents.order(created_at: :desc)
    end

    def show
    end

    def new
      @agent = current_organization.agents.new
    end

    def create
      @agent = current_organization.agents.new(agent_params)

      if @agent.save
        redirect_to web_agent_path(@agent), notice: "Agent was successfully created."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @agent.update(agent_params)
        redirect_to web_agent_path(@agent), notice: "Agent was successfully updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @agent.destroy!
      redirect_to web_agents_path, notice: "Agent was successfully deleted."
    end

    private

    def set_agent
      @agent = current_organization.agents.find(params[:id])
    end

    def agent_params
      params.require(:agent).permit(
        :name, :description, :agent_type, :status,
        capabilities: [], configuration: {}, metadata: {}
      )
    end
  end
end