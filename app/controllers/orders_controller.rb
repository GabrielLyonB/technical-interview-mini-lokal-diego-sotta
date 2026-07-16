class OrdersController < ApplicationController
  def create
    order = Order::CreateFromCartService.new(shop: current_shop, cart: current_cart).create!
    clear_cart!

    redirect_to order_path(order), notice: "La orden fue creada correctamente."
  rescue Order::CreateFromCartService::EmptyCart,
    Order::CreateFromCartService::InsufficientStock => error
    redirect_to cart_path, alert: error.message
  end

  def show
    @order = current_shop.orders
      .includes(sub_orders: [ :maker, { order_items: :product } ])
      .find(params[:id])
  end

  private

  def clear_cart!
    session.delete(:cart)
    @current_cart = nil
  end
end
