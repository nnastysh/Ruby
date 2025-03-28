class Api::V1::ClientSetGroupsController < ApplicationController
  before_action :set_client_set_group, only: %i[ show update destroy ]

  # GET /client_set_groups
  def index
    @client_set_groups = ClientSetGroup.all

    render json: @client_set_groups
  end

  # GET /client_set_groups/1
  def show
    render json: @client_set_group
  end

  # POST /client_set_groups
  def create
    @client_set_group = ClientSetGroup.new(client_set_group_params)

    if @client_set_group.save
      render json: @client_set_group, status: :created, location: @client_set_group
    else
      render json: @client_set_group.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /client_set_groups/1
  def update
    if @client_set_group.update(client_set_group_params)
      render json: @client_set_group
    else
      render json: @client_set_group.errors, status: :unprocessable_entity
    end
  end

  # DELETE /client_set_groups/1
  def destroy
    @client_set_group.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_client_set_group
      @client_set_group = ClientSetGroup.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def client_set_group_params
      params.expect(client_set_group: [ :clients ])
    end
end
