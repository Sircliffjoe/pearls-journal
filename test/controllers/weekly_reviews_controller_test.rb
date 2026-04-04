require "test_helper"

class WeeklyReviewsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get weekly_reviews_index_url
    assert_response :success
  end

  test "should get show" do
    get weekly_reviews_show_url
    assert_response :success
  end

  test "should get new" do
    get weekly_reviews_new_url
    assert_response :success
  end

  test "should get create" do
    get weekly_reviews_create_url
    assert_response :success
  end
end
