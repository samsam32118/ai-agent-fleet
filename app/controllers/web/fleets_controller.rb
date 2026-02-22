module Web
  class FleetsController < ApplicationController
    before_action :set_fleet, only: [:show, :edit, :update, :destroy]

    def index
      @fleets = current_organization.fleets.order(created_at: :desc)
    end

    def show
    end

    def new
      @fleet = current_organization.fleets.new
    end

    def create
      @fleet = current_organization.fleets.new(fleet_params)

      if @fleet.save
        redirect_to web_fleet_path(@fleet), notice: "Fleet was successfully created."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @fleet.update(fleet_params)
        redirect_to web_fleet_path(@fleet), notice: "Fleet was successfully updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @fleet.destroy!
      redirect_to web_fleets_path, notice: "Fleet was successfully deleted."
    end

    private

    def set_fleet
      @fleet = current_organization.fleets.find(params[:id])
    end

    def fleet_params
      params.require(:fleet).permit(
        :name, :description, :fleet_type, :status,
        configuration: {}
      )
    end
  end
end