Rails.application.routes.draw do
  # Ruta principal
  root "products#index"

  # Autenticación
  get    "/login",  to: "sessions#new"
  post   "/login",  to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  # Páginas
  get "/admin",    to: "pages#admin",    as: "pages_admin"
  get "/cocinero", to: "pages#cocinero"
  get "/hola",     to: "pages#hola"

  # Usuarios
  post "/users/:id/eliminar", to: "users#eliminar", as: "borrar_usuario"
  resources :users, except: [ :show ]

  # Productos
  get "/products", to: "products#index", as: "products"

  # Carrito
  post   "/cart/add/:id",        to: "cart#add",    as: "add_to_cart"
  get    "/cart",                to: "cart#show",   as: "cart"
  delete "/cart",                to: "cart#clear",  as: "clear_cart"
  delete "/cart/remove/:id",     to: "cart#remove", as: "remove_from_cart"
  post   "cart/create_order",    to: "cart#create_order", as: :create_order

  # Health Check
  get "up" => "rails/health#show", as: :rails_health_check

  # Área de administración
  namespace :admin do
    resources :orders, only: [ :index, :show, :update ]
    resources :users, only: [ :new, :create ]
  end
end
