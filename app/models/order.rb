class Order < ApplicationRecord
    belongs_to :user, optional: true
    has_many :order_products, dependent: :destroy
    has_many :products, through: :order_products

    def total
        order_products.includes(:product).sum { |op| op.product.price * op.quantity }
    end
end
