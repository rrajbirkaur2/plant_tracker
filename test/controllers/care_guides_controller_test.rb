require "test_helper"

class CareGuidesControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get care_guides_show_url
    assert_response :success
  end
end
