class CartController < ApplicationController

  def add
    session[:cart] ||= []
    session[:cart] << params[:id].to_i
    redirect_to products_path, notice: "Producto agregado al carrito"
  end

  def show
    product_ids = session[:cart] || []
    @cart_items = product_ids.map { |id| Product.find_by(id: id) }.compact

    # Asegúrate de que siempre sea un arreglo
    @cart_items ||= []

    if logged_in?
      @user_orders = current_user.orders.includes(order_products: :product).order(created_at: :desc)
    else
      @user_orders = []
    end
  end


  def clear
    session[:cart] = []
    redirect_to cart_path, notice: "Has cancelado tu compra."
  end

  def remove
    session[:cart] ||= []
    id = params[:id].to_i
    if index = session[:cart].index(id)
      session[:cart].delete_at(index)
    end
    redirect_to cart_path, notice: "Producto eliminado del carrito."
  end
  
  def create_order
    if session[:cart].blank?
      redirect_to cart_path, alert: "Tu carrito está vacío."
      return
    end

    product_counts = session[:cart].tally

    # Crea la orden para el usuario actual, con estado pendiente
    order = Order.create!(user: current_user, status: "pendiente")

    # Asocia productos y cantidades
    product_counts.each do |product_id, quantity|
      order.order_products.create!(product_id: product_id, quantity: quantity)
    end

    # Limpia el carrito y guarda la última orden
    session[:last_order_id] = order.id
    session[:cart] = []

    redirect_to cart_path, notice: "Orden creada exitosamente."
  rescue => e
    redirect_to cart_path, alert: "Ocurrió un error al crear la orden: #{e.message}"
  end


end
