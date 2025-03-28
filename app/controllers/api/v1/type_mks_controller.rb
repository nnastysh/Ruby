class Api::V1::TypeMksController < ApplicationController
  before_action :set_type_mk, only: %i[ show update destroy ]

  # GET /type_mks
  def index
    @type_mks = TypeMk.all

    render json: @type_mks
  end

  # GET /type_mks/1
  def show
    render json: @type_mk
  end

  # POST /type_mks
  def create
    @type_mk = TypeMk.new(type_mk_params)

    if @type_mk.save
      render json: @type_mk, status: :created, location: @type_mk
    else
      render json: @type_mk.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /type_mks/1
  def update
    if @type_mk.update(type_mk_params)
      render json: @type_mk
    else
      render json: @type_mk.errors, status: :unprocessable_entity
    end
  end

  # DELETE /type_mks/1
  def destroy
    @type_mk.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_type_mk
      @type_mk = TypeMk.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def type_mk_params
      params.expect(type_mk: [ :type ])
    end
end
