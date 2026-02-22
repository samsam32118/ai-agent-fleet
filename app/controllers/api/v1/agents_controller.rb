module Api
  module V1
    class AgentsController < BaseController
      before_action :set_agent, only: [:show, :update, :destroy, :health, :runs, :metrics, :execute]

      def index
        @agents = current_api_user.organization.agents
                                 .page(params[:page])
                                 .per(params[:per_page] || 10)

        render json: {
          data: @agents.map { |a| AgentSerializer.new(a).as_json },
          meta: pagination_meta(@agents)
        }
      end

      def show
        render json: { data: AgentSerializer.new(@agent).as_json }
      end

      def create
        @agent = current_api_user.organization.agents.new(agent_params)

        if @agent.save
          render json: { data: AgentSerializer.new(@agent).as_json }, status: :created
        else
          render json: { errors: @agent.errors }, status: :unprocessable_entity
        end
      end

      def update
        if @agent.update(agent_params)
          render json: { data: AgentSerializer.new(@agent).as_json }
        else
          render json: { errors: @agent.errors }, status: :unprocessable_entity
        end
      end

      def destroy
        @agent.destroy!
        head :no_content
      end

      def health
        @agent.update_health!(params[:status])
        render json: { data: AgentSerializer.new(@agent).as_json }
      end

      def runs
        @runs = @agent.runs.order(created_at: :desc).limit(50)
        render json: { data: @runs.map { |r| RunSerializer.new(r).as_json } }
      end

      def metrics
        render json: { data: @agent.metrics_summary }
      end

      def execute
        run = RunExecutor.new(@agent, current_api_user).call(params[:task])
        render json: { data: RunSerializer.new(run).as_json }
      end

      private

      def set_agent
        @agent = current_api_user.organization.agents.find(params[:id])
      end

      def agent_params
        params.require(:agent).permit(
          :name, :description, :agent_type, :status,
          capabilities: [], configuration: {}, metadata: {}
        )
      end

      def pagination_meta(collection)
        {
          total: collection.total_count,
          page: collection.current_page,
          per_page: collection.limit_value,
          pages: collection.total_pages
        }
      end
    end
  end
end