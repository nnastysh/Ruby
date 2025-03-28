class Api::V1::MasterClassesController < ApplicationController
  before_action :set_master_class, only: %i[ show update destroy ]

  # GET /master_classes
  def index
    @master_classes = MasterClass.all

    render json: @master_classes
  end

  # GET /master_classes/1
  def show
    render json: @master_class
  end

  # POST /master_classes
  def create
    @master_class = MasterClass.new(master_class_params)

    if @master_class.save
      render json: @master_class, status: :created, location: @master_class
    else
      render json: @master_class.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /master_classes/1
  def update
    if @master_class.update(master_class_params)
      render json: @master_class
    else
      render json: @master_class.errors, status: :unprocessable_entity
    end
  end

  # DELETE /master_classes/1
  def destroy
    @master_class.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_master_class
      @master_class = MasterClass.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def master_class_params
      params.expect(master_class: [ :events_id, :cities_id, :categories_of_visitors_id, :types_mk_id, :formats_id, :holding_time_id, :prices_id, :languages_id ])
    end
end
