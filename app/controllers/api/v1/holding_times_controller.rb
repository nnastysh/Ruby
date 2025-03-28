class Api::V1::HoldingTimesController < ApplicationController
  before_action :set_holding_time, only: %i[ show update destroy ]

  # GET /holding_times
  def index
    @holding_times = HoldingTime.all

    render json: @holding_times
  end

  # GET /holding_times/1
  def show
    render json: @holding_time
  end

  # POST /holding_times
  def create
    @holding_time = HoldingTime.new(holding_time_params)

    if @holding_time.save
      render json: @holding_time, status: :created, location: @holding_time
    else
      render json: @holding_time.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /holding_times/1
  def update
    if @holding_time.update(holding_time_params)
      render json: @holding_time
    else
      render json: @holding_time.errors, status: :unprocessable_entity
    end
  end

  # DELETE /holding_times/1
  def destroy
    @holding_time.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_holding_time
      @holding_time = HoldingTime.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def holding_time_params
      params.expect(holding_time: [ :time, :day ])
    end
end
