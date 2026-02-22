module Api
  module V1
    class BaseController < ApplicationController
      skip_before_action :authenticate_user!
      before_action :authenticate_api_token!

      private

      def authenticate_api_token!
        # JWT or API key authentication
        token = request.headers["Authorization"]&.gsub("Bearer ", "")
        unless valid_token?(token)
          render json: { error: "Unauthorized" }, status: :unauthorized
        end
      end

      def valid_token?(token)
        # Implement JWT validation
        # For now, simple check
        token.present?
      end

      def current_api_user
        @current_api_user ||= User.find_by(api_token: extract_token)
      end

      def extract_token
        request.headers["Authorization"]&.gsub("Bearer ", "")
      end
    end
  end
end