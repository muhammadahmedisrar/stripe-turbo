class Product < ApplicationRecord
  has_many :order_items, dependent: :destroy
  has_many :orders, through: :order_items

  validates :name, presence: true
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :stripe_product_id, presence: true, uniqueness: true
  validates :stripe_price_id, presence: true, uniqueness: true

  scope :active, -> { where(active: true) }

  def formatted_price
    "$#{price}"
  end
end
