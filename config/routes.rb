# config/routes.rb
Rails.application.routes.draw do
  root "restaurants#index"

  resources :restaurants, only: [:index, :new, :create, :show] do
    resources :reviews, only: [:create]   # nur POST
  end
end
