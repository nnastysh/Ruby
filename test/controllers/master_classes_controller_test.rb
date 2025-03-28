require "test_helper"

class MasterClassesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @master_class = master_classes(:one)
  end

  test "should get index" do
    get master_classes_url, as: :json
    assert_response :success
  end

  test "should create master_class" do
    assert_difference("MasterClass.count") do
      post master_classes_url, params: { master_class: { categories_of_visitors_id: @master_class.categories_of_visitors_id, cities_id: @master_class.cities_id, events_id: @master_class.events_id, formats_id: @master_class.formats_id, holding_time_id: @master_class.holding_time_id, languages_id: @master_class.languages_id, prices_id: @master_class.prices_id, types_mk_id: @master_class.types_mk_id } }, as: :json
    end

    assert_response :created
  end

  test "should show master_class" do
    get master_class_url(@master_class), as: :json
    assert_response :success
  end

  test "should update master_class" do
    patch master_class_url(@master_class), params: { master_class: { categories_of_visitors_id: @master_class.categories_of_visitors_id, cities_id: @master_class.cities_id, events_id: @master_class.events_id, formats_id: @master_class.formats_id, holding_time_id: @master_class.holding_time_id, languages_id: @master_class.languages_id, prices_id: @master_class.prices_id, types_mk_id: @master_class.types_mk_id } }, as: :json
    assert_response :success
  end

  test "should destroy master_class" do
    assert_difference("MasterClass.count", -1) do
      delete master_class_url(@master_class), as: :json
    end

    assert_response :no_content
  end
end
