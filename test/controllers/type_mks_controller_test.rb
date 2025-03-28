require "test_helper"

class TypeMksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @type_mk = type_mks(:one)
  end

  test "should get index" do
    get type_mks_url, as: :json
    assert_response :success
  end

  test "should create type_mk" do
    assert_difference("TypeMk.count") do
      post type_mks_url, params: { type_mk: { type: @type_mk.type } }, as: :json
    end

    assert_response :created
  end

  test "should show type_mk" do
    get type_mk_url(@type_mk), as: :json
    assert_response :success
  end

  test "should update type_mk" do
    patch type_mk_url(@type_mk), params: { type_mk: { type: @type_mk.type } }, as: :json
    assert_response :success
  end

  test "should destroy type_mk" do
    assert_difference("TypeMk.count", -1) do
      delete type_mk_url(@type_mk), as: :json
    end

    assert_response :no_content
  end
end
