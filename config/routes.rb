Rails.application.routes.draw do
  namespace :admin do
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
    resources :stores
  end

end
