class CartItem
  attr_reader :product, :quantity

  def initialize(product:, quantity:)
    @product = product
    @quantity = quantity
  end

  def subtotal_cents
    product.price_cents * quantity
  end
end
