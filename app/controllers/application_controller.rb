class ApplicationController < ActionController::Base
  before_action :set_stripe_keys

  private

  def set_stripe_keys
    # Set default test keys if not configured
    unless Rails.application.config.stripe_publishable_key
      Rails.application.config.stripe_publishable_key = 'pk_test_demo_key'
    end
  end
end
