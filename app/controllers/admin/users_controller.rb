class Admin::UsersController < ApplicationController
    before_action :require_admin

    def index
      @users = User.all
    end
  
    def new
      @user = User.new
    end
  
    def create
      @user = User.new(admin_user_params)
      if @user.save
        redirect_to admin_users_path, notice: "Usuario creado correctamente."
      else
        render :new
      end
    end
  
    # editar, actualizar, eliminar...
  
    private
  
    def admin_user_params
      params.require(:user).permit(:username, :email, :password, :password_confirmation, :role)
    end
  
    def require_admin
      redirect_to root_path, alert: "Acceso denegado." unless current_user&.admin?
    end
  end

