class Api::V1::OrdersController < ActionController::API
  before_action :authenticate_shop!

  # rubocop:disable Metrics/AbcSize, Metrics/MethodLength
  def cancel
    order = Order.includes(order_items: :product).find(params[:id])

    if order.cancelled?
      render json: {
        order: {
          id: order.id,
          status: order.status,
          total_cents: order.total_cents,
          restored_products: []
        }
      }
      return
    end

    restored_products = order.order_items.map do |order_item|
      product = order_item.product
      product.increment!(:stock, order_item.quantity)

      {
        id: product.id,
        name: product.name,
        restored_quantity: order_item.quantity,
        stock: product.stock
      }
    end

    order.update!(status: "cancelled")

    render json: {
      order: {
        id: order.id,
        status: order.status,
        total_cents: order.total_cents,
        restored_products: restored_products
      }
    }
  rescue ActiveRecord::RecordNotFound
    render json: { error: "No encontramos la orden." }, status: :not_found
  rescue ActiveRecord::RecordInvalid => error
    render json: { error: error.record.errors.full_messages.to_sentence }, status: :unprocessable_entity
  end
  # rubocop:enable Metrics/AbcSize, Metrics/MethodLength

  private

  attr_reader :current_shop

  def authenticate_shop!
    scheme, token = request.authorization.to_s.split(" ", 2)
    @current_shop = Shop.find_by(api_key: token) if scheme == "Bearer" && token.present?
    return if current_shop

    render json: { error: "API key inválida." }, status: :unauthorized
  end
end
