require "test_helper"

class StripeControllerTest < ActionDispatch::IntegrationTest
  test "should get webhooks" do
    get stripe_webhooks_url
    assert_response :success
  end
end
