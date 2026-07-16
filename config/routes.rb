Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "catalog#index"

  resource :cart, only: :show
  resources :cart_items, only: [ :create, :update, :destroy ]
  resources :orders, only: [ :create, :show ]
end
