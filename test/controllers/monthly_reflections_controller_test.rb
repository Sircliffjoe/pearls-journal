require "test_helper"

class MonthlyReflectionsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get monthly_reflections_index_url
    assert_response :success
  end

  test "should get show" do
    get monthly_reflections_show_url
    assert_response :success
  end

  test "should get new" do
    get monthly_reflections_new_url
    assert_response :success
  end

  test "should get create" do
    get monthly_reflections_create_url
    assert_response :success
  end
end
