Rails.application.routes.draw do
  # Devise routes
  devise_for :users

  # API routes
  namespace :api do
    namespace :v1 do
      resources :organizations, only: [:show, :update] do
        get :stats, on: :member
      end

      resources :agents do
        member do
          post :health
          get :runs
          get :metrics
          post :execute
        end
      end

      resources :fleets do
        member do
          get :agents
          post :agents, to: "fleet_agents#create"
          delete "agents/:agent_id", to: "fleet_agents#destroy", as: :agent
          get :runs
          post :execute
        end
      end

      resources :runs do
        member do
          get :logs
          post :logs, to: "run_logs#create"
          get :metrics
        end
      end

      resources :policies do
        member do
          get :violations
          post :validate
        end
      end

      resources :users do
        collection do
          get :me
          patch :me, to: "users#update_me"
        end
      end

      namespace :analytics do
        get :dashboard
        get :agents
        get :fleets
        get :runs
        get :costs
        get :usage
      end
    end
  end

  # Web UI routes
  namespace :web do
    root to: "dashboard#index"
    resources :agents
    resources :fleets
    resources :runs
    resources :policies
    resource :settings, only: [:show, :update]
  end

  # Root route
  root "web/dashboard#index"
end