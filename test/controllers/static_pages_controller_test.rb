require "test_helper"

class StaticPagesControllerTest < ActionDispatch::IntegrationTest
  test "should get pricing" do
    get static_pages_pricing_url
    assert_response :success
  end

  test "should get features" do
    get static_pages_features_url
    assert_response :success
  end

  test "should get about" do
    get static_pages_about_url
    assert_response :success
  end

  test "should get contact" do
    get static_pages_contact_url
    assert_response :success
  end
end
