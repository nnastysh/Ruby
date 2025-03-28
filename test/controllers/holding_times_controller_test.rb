require "test_helper"

class HoldingTimesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @holding_time = holding_times(:one)
  end

  test "should get index" do
    get holding_times_url, as: :json
    assert_response :success
  end

  test "should create holding_time" do
    assert_difference("HoldingTime.count") do
      post holding_times_url, params: { holding_time: { day: @holding_time.day, time: @holding_time.time } }, as: :json
    end

    assert_response :created
  end

  test "should show holding_time" do
    get holding_time_url(@holding_time), as: :json
    assert_response :success
  end

  test "should update holding_time" do
    patch holding_time_url(@holding_time), params: { holding_time: { day: @holding_time.day, time: @holding_time.time } }, as: :json
    assert_response :success
  end

  test "should destroy holding_time" do
    assert_difference("HoldingTime.count", -1) do
      delete holding_time_url(@holding_time), as: :json
    end

    assert_response :no_content
  end
end
