Rails.application.routes.draw do
  devise_for :users

  resources :posts do
    resources :comments, only: [:create, :destroy, :edit, :update,]
  end

  post '/checkout/create', to: 'checkout#create'

  get "up" => "rails/health#show", as: :rails_health_check


  root "posts#index"

end
