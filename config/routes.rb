Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "catalog#index"

  resource :cart, only: :show
  resources :cart_items, only: [ :create, :update, :destroy ]
  resources :orders, only: [ :create, :show ]

  namespace :api do
    namespace :v1 do
      resources :orders, only: [] do
        post :cancel, on: :member
      end
    end
  end
end
