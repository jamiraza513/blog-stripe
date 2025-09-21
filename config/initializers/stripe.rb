# config/initializers/stripe.rb
Stripe.api_version = "2022-11-15" # optional: pin an API version
Stripe.api_key = Rails.application.credentials.dig(:stripe, :secret_key) || ENV['STRIPE_SECRET_KEY']
