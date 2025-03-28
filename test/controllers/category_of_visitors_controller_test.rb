require "test_helper"

class CategoryOfVisitorsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @category_of_visitor = category_of_visitors(:one)
  end

  test "should get index" do
    get category_of_visitors_url, as: :json
    assert_response :success
  end

  test "should create category_of_visitor" do
    assert_difference("CategoryOfVisitor.count") do
      post category_of_visitors_url, params: { category_of_visitor: { amount_group_id: @category_of_visitor.amount_group_id, categories: @category_of_visitor.categories } }, as: :json
    end

    assert_response :created
  end

  test "should show category_of_visitor" do
    get category_of_visitor_url(@category_of_visitor), as: :json
    assert_response :success
  end

  test "should update category_of_visitor" do
    patch category_of_visitor_url(@category_of_visitor), params: { category_of_visitor: { amount_group_id: @category_of_visitor.amount_group_id, categories: @category_of_visitor.categories } }, as: :json
    assert_response :success
  end

  test "should destroy category_of_visitor" do
    assert_difference("CategoryOfVisitor.count", -1) do
      delete category_of_visitor_url(@category_of_visitor), as: :json
    end

    assert_response :no_content
  end
end
