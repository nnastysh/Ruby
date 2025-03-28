require "test_helper"

class FormatsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @format = formats(:one)
  end

  test "should get index" do
    get formats_url, as: :json
    assert_response :success
  end

  test "should create format" do
    assert_difference("Format.count") do
      post formats_url, params: { format: { format: @format.format, languages_id: @format.languages_id } }, as: :json
    end

    assert_response :created
  end

  test "should show format" do
    get format_url(@format), as: :json
    assert_response :success
  end

  test "should update format" do
    patch format_url(@format), params: { format: { format: @format.format, languages_id: @format.languages_id } }, as: :json
    assert_response :success
  end

  test "should destroy format" do
    assert_difference("Format.count", -1) do
      delete format_url(@format), as: :json
    end

    assert_response :no_content
  end
end
