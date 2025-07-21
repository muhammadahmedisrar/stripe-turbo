class StripeController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:webhooks]

  def webhooks
    payload = request.body.read
    sig_header = request.env['HTTP_STRIPE_SIGNATURE']
    endpoint_secret = Rails.application.config.stripe_webhook_secret

    begin
      event = Stripe::Webhook.construct_event(payload, sig_header, endpoint_secret)
    rescue JSON::ParserError => e
      return head :bad_request
    rescue Stripe::SignatureVerificationError => e
      return head :bad_request
    end

    case event.type
    when 'payment_intent.succeeded'
      handle_payment_succeeded(event.data.object)
    when 'payment_intent.payment_failed'
      handle_payment_failed(event.data.object)
    end

    head :ok
  end

  private

  def handle_payment_succeeded(payment_intent)
    order = Order.find_by(stripe_payment_intent_id: payment_intent.id)
    return unless order

    order.update(status: 'paid')
    
    # Broadcast the update via Turbo Streams
    Turbo::StreamsChannel.broadcast_replace_to(
      "order_#{order.id}",
      target: "order_status_#{order.id}",
      partial: "orders/status",
      locals: { order: order }
    )
  end

  def handle_payment_failed(payment_intent)
    order = Order.find_by(stripe_payment_intent_id: payment_intent.id)
    return unless order

    order.update(status: 'failed')
    
    # Broadcast the update via Turbo Streams
    Turbo::StreamsChannel.broadcast_replace_to(
      "order_#{order.id}",
      target: "order_status_#{order.id}",
      partial: "orders/status",
      locals: { order: order }
    )
  end
end
