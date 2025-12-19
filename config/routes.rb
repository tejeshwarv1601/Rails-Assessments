Rails.application.routes.draw do
  namespace :admin do
    get "products/index"
    get "products/new"
    get "products/create"
    get "products/edit"
    get "products/update"
    get "products/destroy"
    get "stores/index"
    get "stores/show"
    get "stores/new"
    get "stores/create"
    get "stores/edit"
    get "stores/update"
    get "stores/destroy"
    get "dashboard/index"
  end
  devise_for :users
  root "home#index"

  namespace :admin do
    get "dashboard", to: "dashboard#index"
    resources :stores do
      resources :products
    end
  end

end
