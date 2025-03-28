require "test_helper"

class AmountGroupsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @amount_group = amount_groups(:one)
  end

  test "should get index" do
    get amount_groups_url, as: :json
    assert_response :success
  end

  test "should create amount_group" do
    assert_difference("AmountGroup.count") do
      post amount_groups_url, params: { amount_group: { max: @amount_group.max, min: @amount_group.min } }, as: :json
    end

    assert_response :created
  end

  test "should show amount_group" do
    get amount_group_url(@amount_group), as: :json
    assert_response :success
  end

  test "should update amount_group" do
    patch amount_group_url(@amount_group), params: { amount_group: { max: @amount_group.max, min: @amount_group.min } }, as: :json
    assert_response :success
  end

  test "should destroy amount_group" do
    assert_difference("AmountGroup.count", -1) do
      delete amount_group_url(@amount_group), as: :json
    end

    assert_response :no_content
  end
end
