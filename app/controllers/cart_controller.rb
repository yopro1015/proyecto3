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

  user = User.find_by(id: session[:user_id])
  unless user
    redirect_to login_path, alert: "Debes iniciar sesión para realizar un pedido."
    return
  end

  product_counts = session[:cart].tally

  # Calcula el total
  total = product_counts.sum do |product_id, quantity|
    product = Product.find(product_id)
    product.price * quantity
  end

  # Crea la orden asociada al usuario, agregando el nombre de usuario en customer_name
  order = Order.create!(
    user_id: user.id,
    customer_name: user.username,  # Asumiendo que tienes alguno de esos campos
    status: "pendiente",
    total: total
  )

  # Asocia productos a la orden
  product_counts.each do |product_id, quantity|
    order.order_products.create!(product_id: product_id, quantity: quantity)
  end

  # Limpiar carrito y guardar ID de la orden creada
  session[:last_order_id] = order.id
  session[:cart] = []

  redirect_to cart_path, notice: "Orden creada exitosamente."
rescue => e
  redirect_to cart_path, alert: "Ocurrió un error al crear la orden: #{e.message}"
end


end
