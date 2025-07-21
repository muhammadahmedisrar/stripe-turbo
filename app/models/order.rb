class Order < ApplicationRecord
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items

  attr_accessor :quantity

  validates :user_email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :total, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :status, presence: true, inclusion: { in: %w[pending paid failed cancelled] }
  validates :stripe_payment_intent_id, presence: true, uniqueness: true, allow_nil: true

  before_validation :set_default_status, on: :create

  def paid?
    status == 'paid'
  end

  def pending?
    status == 'pending'
  end

  def failed?
    status == 'failed'
  end

  private

  def set_default_status
    self.status ||= 'pending'
  end
end
