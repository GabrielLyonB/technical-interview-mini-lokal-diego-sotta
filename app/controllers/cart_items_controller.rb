class CartItemsController < ApplicationController
  rescue_from Cart::InvalidQuantity, with: :invalid_quantity

  def create
    current_cart.add(product, params[:quantity])
    persist_cart!

    redirect_back fallback_location: root_path, notice: "#{product.name} fue agregado al carrito."
  end

  def update
    current_cart.update(product, params[:quantity])
    persist_cart!

    redirect_to cart_path, notice: "Actualizamos la cantidad de #{product.name}."
  end

  def destroy
    current_cart.remove(product)
    persist_cart!

    redirect_to cart_path, notice: "#{product.name} fue eliminado del carrito."
  end

  private

  def persist_cart!
    session[:cart] = current_cart.to_h
  end

  def product
    @product ||= Product.find(params[:id] || params[:product_id])
  end

  def invalid_quantity(error)
    redirect_back fallback_location: cart_path, alert: error.message
  end
end
