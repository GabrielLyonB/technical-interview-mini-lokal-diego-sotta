class Cart
  class InvalidQuantity < StandardError; end

  attr_reader :quantities

  def initialize(raw_quantities = {})
    @quantities = normalize(raw_quantities)
  end

  def add(product, quantity)
    quantity = positive_quantity!(quantity)
    quantities[product.id.to_s] = quantity_for(product) + quantity
    clear_items_cache
  end

  def update(product, quantity)
    quantities[product.id.to_s] = positive_quantity!(quantity)
    clear_items_cache
  end

  def remove(product)
    quantities.delete(product.id.to_s)
    clear_items_cache
  end

  def quantity_for(product)
    quantities.fetch(product.id.to_s, 0)
  end

  def items
    @items ||= products_by_id.filter_map do |product_id, product|
      CartItem.new(product: product, quantity: quantities.fetch(product_id))
    end
  end

  def grouped_items
    items.group_by { |item| item.product.maker }
  end

  def total_cents
    items.sum(&:subtotal_cents)
  end

  def total_quantity
    items.sum(&:quantity)
  end

  def empty?
    items.empty?
  end

  def to_h
    quantities.dup
  end

  private

  def normalize(raw_quantities)
    raw_quantities.to_h.each_with_object({}) do |(product_id, raw_quantity), normalized|
      quantity = Integer(raw_quantity, exception: false)
      normalized[product_id.to_s] = quantity if quantity&.positive?
    end
  end

  def positive_quantity!(raw_quantity)
    quantity = Integer(raw_quantity, exception: false)
    raise InvalidQuantity, "La cantidad debe ser mayor que cero." unless quantity&.positive?

    quantity
  end

  def products_by_id
    Product.includes(:maker).where(id: quantities.keys).index_by { |product| product.id.to_s }
  end

  def clear_items_cache
    @items = nil
  end
end
