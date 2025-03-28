class Api::V1::ClientMasterClassesController < ApplicationController
  before_action :set_client_master_class, only: %i[ show update destroy ]

  # GET /client_master_classes
  def index
    @client_master_classes = ClientMasterClass.all

    render json: @client_master_classes
  end

  # GET /client_master_classes/1
  def show
    render json: @client_master_class
  end

  # POST /client_master_classes
  def create
    @client_master_class = ClientMasterClass.new(client_master_class_params)

    if @client_master_class.save
      render json: @client_master_class, status: :created, location: @client_master_class
    else
      render json: @client_master_class.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /client_master_classes/1
  def update
    if @client_master_class.update(client_master_class_params)
      render json: @client_master_class
    else
      render json: @client_master_class.errors, status: :unprocessable_entity
    end
  end

  # DELETE /client_master_classes/1
  def destroy
    @client_master_class.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_client_master_class
      @client_master_class = ClientMasterClass.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def client_master_class_params
      params.expect(client_master_class: [ :client_id, :master_class_id, :booking_date ])
    end
end
