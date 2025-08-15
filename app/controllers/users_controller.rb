class UsersController < ApplicationController
  before_action :require_login, only: [ :index, :show, :edit, :update, :eliminar ]
  before_action :require_admin, only: [ :index, :eliminar ]  # Solo admin puede listar y eliminar usuarios
  before_action :set_user, only: [ :show, :edit, :update, :eliminar ]
  before_action :authorize_user_or_admin, only: [ :edit, :update ]
  before_action :require_admin, only: [ :edit, :update, :eliminar ]

  # GET /users
  def index
    @users = User.all
  end

  # GET /users/:id
  def show
  end

  # GET /users/new
  def new
    @user = User.new
  end

  # POST /users
  def create
    @user = User.new(user_params_create)
    if @user.save
      if current_user&.admin?
        redirect_to users_path, notice: "Usuario creado exitosamente."
      else
        redirect_to login_path, notice: "Usuario creado con éxito. Inicia sesión."
      end
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /users/:id/edit
  def edit
  end

  # PATCH/PUT /users/:id
  def update
    if @user.update(user_params_update)
      redirect_to @user, notice: "Usuario actualizado exitosamente."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /users/:id
  def eliminar
    @user = User.find(params[:id])
    @user.destroy
    redirect_to users_path, notice: "Usuario eliminado correctamente."
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def authorize_user_or_admin
    unless current_user == @user || current_user&.admin?
      redirect_to root_path, alert: "No tienes permiso para editar este usuario."
    end
  end

  # Para creación (por admin o registro normal)
  def user_params_create
    permitted = [ :username, :email, :password, :password_confirmation ]
    permitted << :role if current_user&.admin?

    params.require(:user).permit(permitted).tap do |whitelisted|
      whitelisted[:role] ||= "usuario"
    end
  end

  # Para actualización
  def user_params_update
    if current_user&.admin?
      params.require(:user).permit(:username, :email, :password, :password_confirmation, :role)
    else
      params.require(:user).permit(:username, :email, :password, :password_confirmation)
    end
  end
end
