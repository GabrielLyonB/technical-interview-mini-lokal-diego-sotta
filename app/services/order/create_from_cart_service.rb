class Order::CreateFromCartService
  class EmptyCart < StandardError; end

  class InsufficientStock < StandardError
    attr_reader :product, :requested_quantity, :available_stock

    def initialize(product:, requested_quantity:)
      @product = product
      @requested_quantity = requested_quantity
      @available_stock = product.stock

      super("No hay stock suficiente de #{product.name}. Hay #{available_stock} unidades disponibles.")
    end
  end

  def initialize(shop:, cart:)
    @shop = shop
    @cart = cart
  end

  def create!
    items = cart.items
    raise EmptyCart, "Agrega productos antes de crear la orden." if items.empty?

    Order.transaction do
      products = lock_products(items)
      validate_stock!(items, products)

      order = shop.orders.create!(placed_at: Time.current)
      create_sub_orders!(order, items, products)
      deduct_stock!(items, products)
      order
    end
  end

  private

  attr_reader :shop, :cart

  def lock_products(items)
    Product.lock.where(id: items.map { |item| item.product.id }).order(:id).index_by(&:id)
  end

  def validate_stock!(items, products)
    items.each do |item|
      product = products.fetch(item.product.id)
      next if product.stock >= item.quantity

      raise InsufficientStock.new(product: product, requested_quantity: item.quantity)
    end
  end

  def create_sub_orders!(order, items, products)
    grouped_items(items, products).each do |maker, maker_items|
      sub_order = order.sub_orders.create!(maker: maker)
      create_order_items!(sub_order, maker_items, products)
    end
  end

  def grouped_items(items, products)
    items.group_by { |item| products.fetch(item.product.id).maker }
  end

  def create_order_items!(sub_order, items, products)
    items.each do |item|
      product = products.fetch(item.product.id)

      sub_order.order_items.create!(
        product: product,
        quantity: item.quantity,
        unit_price_cents: product.price_cents
      )
    end
  end

  def deduct_stock!(items, products)
    items.each do |item|
      product = products.fetch(item.product.id)
      product.update!(stock: product.stock - item.quantity)
    end
  end
end
