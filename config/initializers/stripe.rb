# Safely get Stripe credentials
stripe_credentials = Rails.application.credentials.stripe rescue nil

Stripe.api_key = stripe_credentials&.dig(:secret_key) || ENV['STRIPE_SECRET_KEY'] || 'sk_test_demo_key'

# Set the publishable key for use in JavaScript
Rails.application.config.stripe_publishable_key = stripe_credentials&.dig(:publishable_key) || ENV['STRIPE_PUBLISHABLE_KEY'] || 'pk_test_demo_key'

# Configure webhook endpoint secret
Rails.application.config.stripe_webhook_secret = stripe_credentials&.dig(:webhook_secret) || ENV['STRIPE_WEBHOOK_SECRET'] || 'whsec_demo_key' 