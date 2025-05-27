Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  # andres
  root "products#index", as: "products", as: "root"

  get '/login',  to: 'sessions#new'
  post '/login', to: 'sessions#create'
  delete '/logout', to: 'sessions#destroy'
  get "/admin", to: "pages#admin"
  get "/cocinero", to: "pages#cocinero"
  get "/hola", to: "pages#hola"
  get "pages/admin", to: "pages#admin", as: "pages_admin"
  post "/users/:id/eliminar", to: "users#eliminar", as: "borrar_usuario"

  resources :users, except: [ :show ]

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  get "/products", to: "products#index"
  post "/cart/add/:id", to: "cart#add", as: "add_to_cart"
  get "/cart", to: "cart#show", as: :cart
  delete "/cart", to: "cart#clear", as: "clear_cart"
  delete "/cart/remove/:id", to: "cart#remove", as: "remove_from_cart"
  post 'cart/create_order', to: 'cart#create_order', as: :create_order


  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
  namespace :admin do
    resources :orders, only: [ :index, :show, :update ]
    resources :users, only: [:new, :create]
  end
end
