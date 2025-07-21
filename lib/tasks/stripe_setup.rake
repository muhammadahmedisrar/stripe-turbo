namespace :stripe do
  desc "Set up Stripe products and sample data"
  task setup: :environment do
    puts "Setting up Stripe products and sample data..."
    
    # Sample products
    products_data = [
      {
        name: "Premium Coffee Mug",
        description: "A beautiful ceramic coffee mug with premium finish. Perfect for your morning brew.",
        price: 24.99
      },
      {
        name: "Wireless Bluetooth Headphones",
        description: "High-quality wireless headphones with noise cancellation and 30-hour battery life.",
        price: 89.99
      },
      {
        name: "Organic Cotton T-Shirt",
        description: "Comfortable organic cotton t-shirt available in multiple colors and sizes.",
        price: 34.99
      },
      {
        name: "Smart Fitness Watch",
        description: "Track your fitness goals with this advanced smartwatch featuring heart rate monitoring.",
        price: 199.99
      },
      {
        name: "Artisan Soap Set",
        description: "Handcrafted artisan soap set with natural ingredients and delightful fragrances.",
        price: 19.99
      }
    ]
    
    products_data.each do |product_data|
      begin
        # Create Stripe product
        stripe_product = Stripe::Product.create({
          name: product_data[:name],
          description: product_data[:description]
        })
        
        # Create Stripe price
        stripe_price = Stripe::Price.create({
          product: stripe_product.id,
          unit_amount: (product_data[:price] * 100).to_i, # Convert to cents
          currency: 'usd'
        })
        
        # Create local product
        Product.create!(
          name: product_data[:name],
          description: product_data[:description],
          price: product_data[:price],
          stripe_product_id: stripe_product.id,
          stripe_price_id: stripe_price.id,
          active: true
        )
        
        puts "✅ Created product: #{product_data[:name]}"
      rescue => e
        puts "❌ Failed to create product #{product_data[:name]}: #{e.message}"
      end
    end
    
    puts "\n🎉 Stripe setup completed!"
    puts "📝 Don't forget to:"
    puts "   1. Set up your Stripe webhook endpoint"
    puts "   2. Configure your Stripe keys in credentials or environment variables"
    puts "   3. Test the payment flow with Stripe test cards"
  end
end 