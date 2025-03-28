require "test_helper"

class ClientMasterClassesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @client_master_class = client_master_classes(:one)
  end

  test "should get index" do
    get client_master_classes_url, as: :json
    assert_response :success
  end

  test "should create client_master_class" do
    assert_difference("ClientMasterClass.count") do
      post client_master_classes_url, params: { client_master_class: { booking_date: @client_master_class.booking_date, client_id: @client_master_class.client_id, master_class_id: @client_master_class.master_class_id } }, as: :json
    end

    assert_response :created
  end

  test "should show client_master_class" do
    get client_master_class_url(@client_master_class), as: :json
    assert_response :success
  end

  test "should update client_master_class" do
    patch client_master_class_url(@client_master_class), params: { client_master_class: { booking_date: @client_master_class.booking_date, client_id: @client_master_class.client_id, master_class_id: @client_master_class.master_class_id } }, as: :json
    assert_response :success
  end

  test "should destroy client_master_class" do
    assert_difference("ClientMasterClass.count", -1) do
      delete client_master_class_url(@client_master_class), as: :json
    end

    assert_response :no_content
  end
end
