require "test_helper"

class ClientSetGroupsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @client_set_group = client_set_groups(:one)
  end

  test "should get index" do
    get client_set_groups_url, as: :json
    assert_response :success
  end

  test "should create client_set_group" do
    assert_difference("ClientSetGroup.count") do
      post client_set_groups_url, params: { client_set_group: { clients: @client_set_group.clients } }, as: :json
    end

    assert_response :created
  end

  test "should show client_set_group" do
    get client_set_group_url(@client_set_group), as: :json
    assert_response :success
  end

  test "should update client_set_group" do
    patch client_set_group_url(@client_set_group), params: { client_set_group: { clients: @client_set_group.clients } }, as: :json
    assert_response :success
  end

  test "should destroy client_set_group" do
    assert_difference("ClientSetGroup.count", -1) do
      delete client_set_group_url(@client_set_group), as: :json
    end

    assert_response :no_content
  end
end
