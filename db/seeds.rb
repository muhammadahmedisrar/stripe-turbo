# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "🌱 Seeding database..."

# Create sample products for demo
products_data = [
  {
    name: "Premium Coffee Mug",
    description: "A beautiful ceramic coffee mug with premium finish. Perfect for your morning brew.",
    price: 24.99,
    stripe_product_id: "prod_demo_coffee_mug",
    stripe_price_id: "price_demo_coffee_mug"
  },
  {
    name: "Wireless Bluetooth Headphones",
    description: "High-quality wireless headphones with noise cancellation and 30-hour battery life.",
    price: 89.99,
    stripe_product_id: "prod_demo_headphones",
    stripe_price_id: "price_demo_headphones"
  },
  {
    name: "Organic Cotton T-Shirt",
    description: "Comfortable organic cotton t-shirt available in multiple colors and sizes.",
    price: 34.99,
    stripe_product_id: "prod_demo_tshirt",
    stripe_price_id: "price_demo_tshirt"
  },
  {
    name: "Smart Fitness Watch",
    description: "Track your fitness goals with this advanced smartwatch featuring heart rate monitoring.",
    price: 199.99,
    stripe_product_id: "prod_demo_watch",
    stripe_price_id: "price_demo_watch"
  },
  {
    name: "Artisan Soap Set",
    description: "Handcrafted artisan soap set with natural ingredients and delightful fragrances.",
    price: 19.99,
    stripe_product_id: "prod_demo_soap",
    stripe_price_id: "price_demo_soap"
  }
]

products_data.each do |product_data|
  Product.find_or_create_by(stripe_product_id: product_data[:stripe_product_id]) do |product|
    product.name = product_data[:name]
    product.description = product_data[:description]
    product.price = product_data[:price]
    product.stripe_price_id = product_data[:stripe_price_id]
    product.active = true
  end
end

puts "✅ Database seeded successfully!"
puts "📦 Created #{Product.count} products"
puts ""
puts "🎉 You can now:"
puts "   1. Visit http://localhost:3000 to see the products"
puts "   2. Try the demo payment flow (no real charges)"
puts "   3. Set up real Stripe keys for production testing"
