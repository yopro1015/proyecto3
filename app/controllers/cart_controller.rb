class CartController < ApplicationController
  # Agrega un producto al carrito; se guarda el id (convertido a entero)
  def add
    session[:cart] ||= []
    session[:cart] << params[:id].to_i
    redirect_to products_path, notice: "Producto agregado al carrito"
  end

  # Muestra los productos que están en el carrito consultando la base de datos
  def show
    # Obtiene la lista de IDs del carrito (ya como enteros)
    product_ids = session[:cart] || []
    # Consulta los productos que están en la base de datos con esos IDs
    @cart_items = session[:cart].map { |id| Product.find(id) } rescue []

    if session[:last_order_id]
      @last_order = Order.find_by(id: session[:last_order_id])
    end
  end



  # Vacía el carrito
  def clear
    session[:cart] = []
    redirect_to cart_path, notice: "Has cancelado tu compra."
  end

  # Elimina un producto del carrito
  def remove
    session[:cart] ||= []
    # Convierte el parámetro a entero y busca la primera ocurrencia para eliminarla
    id = params[:id].to_i
    if index = session[:cart].index(id)
      session[:cart].delete_at(index)
    end
    redirect_to cart_path, notice: "Producto eliminado del carrito."
  end
end
