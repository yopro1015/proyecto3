class Admin::OrdersController < ApplicationController
  before_action :set_order, only: [:show, :update]
  before_action :authorize_admin_or_cocinero

  def index
    @orders = Order.all.order(created_at: :desc)
  end

  def show
  end

  def products
    render plain: "Lista de productos"
  end

  def update
    if @order.update(order_params)
      redirect_to admin_order_path(@order), notice: "Estado actualizado correctamente."
    else
      render :show, alert: "Error al actualizar el estado."
    end
  end

  private

  def set_order
    @order = Order.find(params[:id])
  end

  def order_params
    params.require(:order).permit(:status)
  end

  def authorize_admin_or_cocinero
    unless current_user&.admin? || current_user&.cocinero?
      redirect_to root_path, alert: "No tienes permiso para acceder a esta página."
    end
  end
end

