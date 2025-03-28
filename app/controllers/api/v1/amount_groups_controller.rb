class Api::V1::AmountGroupsController < ApplicationController
  before_action :set_amount_group, only: %i[ show update destroy ]

  # GET /amount_groups
  def index
    @amount_groups = AmountGroup.all

    render json: @amount_groups
  end

  # GET /amount_groups/1
  def show
    render json: @amount_group
  end

  # POST /amount_groups
  def create
    @amount_group = AmountGroup.new(amount_group_params)

    if @amount_group.save
      render json: @amount_group, status: :created, location: @amount_group
    else
      render json: @amount_group.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /amount_groups/1
  def update
    if @amount_group.update(amount_group_params)
      render json: @amount_group
    else
      render json: @amount_group.errors, status: :unprocessable_entity
    end
  end

  # DELETE /amount_groups/1
  def destroy
    @amount_group.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_amount_group
      @amount_group = AmountGroup.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def amount_group_params
      params.expect(amount_group: [ :min, :max ])
    end
end
