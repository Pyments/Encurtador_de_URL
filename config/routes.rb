Rails.application.routes.draw do
  devise_for :users

  root "home#index"

  resources :links, only: [ :index, :new, :create, :destroy ]
  get "/:short_code", to: "redirects#show", as: :short_link
end
