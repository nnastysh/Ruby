class Api::V1::CategoriesOfVisitorsController < ApplicationController

  before_action :set_category_of_visitor, only: %i[ show update destroy ]

  # GET /category_of_visitors
  def index
    @category_of_visitors = CategoryOfVisitor.all

    render json: @category_of_visitors
  end

  # GET /category_of_visitors/1
  def show
    render json: @category_of_visitor
  end

  # POST /category_of_visitors
  def create
    @category_of_visitor = CategoryOfVisitor.new(category_of_visitor_params)

    if @category_of_visitor.save
      render json: @category_of_visitor, status: :created, location: @category_of_visitor
    else
      render json: @category_of_visitor.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /category_of_visitors/1
  def update
    if @category_of_visitor.update(category_of_visitor_params)
      render json: @category_of_visitor
    else
      render json: @category_of_visitor.errors, status: :unprocessable_entity
    end
  end

  # DELETE /category_of_visitors/1
  def destroy
    @category_of_visitor.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_category_of_visitor
      @category_of_visitor = CategoryOfVisitor.find(params.require(:id))
    end
    

    # Only allow a list of trusted parameters through.
    def category_of_visitor_params
      params.require(:category_of_visitor).permit(:amount_group_id, :categories)
    end
    
end
