Rails.application.routes.draw do
  devise_for :users
  root "home#index"

  namespace :admin do
    get 'dashboard', to: 'dashboard#index'
    resources :stores do
      resources :products
    end
  end

  resources :stores, only: [:index, :show] do
    resources :orders, only: [:index, :create]
  end
end