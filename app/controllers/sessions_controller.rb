class SessionsController < ApplicationController
  def new
    # Muestra el formulario de inicio de sesión
  end

  def create
    user = User.find_by(username: params[:username])

    if user&.authenticate(params[:password])
      session[:user_id] = user.id

      # Redirección según el rol del usuario
      if user.admin?
        redirect_to admin_orders_path
      elsif user.cocinero?
        redirect_to admin_orders_path
      else
        redirect_to products_path
      end
    else
      flash.now[:alert] = "Usuario o contraseña inválidos"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to login_path, notice: "Sesión cerrada correctamente."
  end
end
