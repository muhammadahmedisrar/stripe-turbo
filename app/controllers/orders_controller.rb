class OrdersController < ApplicationController
  before_action :set_product, only: [:new, :create]

  def new
    @order = Order.new
  end

  def create
    @order = Order.new(order_params)
    @order.total = @product.price * @order.quantity.to_i

    if @order.save
      # Create order item
      OrderItem.create!(
        order: @order,
        product: @product,
        quantity: @order.quantity,
        unit_price: @product.price
      )
      
      if demo_mode?
        create_demo_payment_intent
      else
        create_stripe_payment_intent
      end
      
      respond_to do |format|
        format.html { redirect_to @order }
        format.turbo_stream do
          render turbo_stream: [
            turbo_stream.replace("order_form", partial: "orders/payment_form", locals: { order: @order }),
            turbo_stream.update("flash", partial: "shared/flash", locals: { message: "Order created! Please complete payment.", type: "notice" })
          ]
        end
      end
    else
      respond_to do |format|
        format.html { render :new, status: :unprocessable_entity }
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "order_form",
            partial: "orders/form",
            locals: { order: @order, product: @product }
          )
        end
      end
    end
  end

  def show
    @order = Order.find(params[:id])
  end

  private

  def set_product
    @product = Product.find(params[:product_id])
  end

  def order_params
    params.require(:order).permit(:user_email, :quantity)
  end

  def demo_mode?
    Rails.application.config.stripe_publishable_key == 'pk_test_demo_key'
  end

  def create_demo_payment_intent
    @order.update(stripe_payment_intent_id: "pi_demo_#{SecureRandom.hex(8)}")
  end

  def create_stripe_payment_intent
    payment_intent = Stripe::PaymentIntent.create(
      amount: (@order.total * 100).to_i, # Convert to cents
      currency: 'usd',
      metadata: {
        order_id: @order.id,
        user_email: @order.user_email
      }
    )
    
    @order.update(stripe_payment_intent_id: payment_intent.id)
  rescue Stripe::StripeError => e
    @order.errors.add(:base, "Payment setup failed: #{e.message}")
    raise ActiveRecord::Rollback
  end
end
