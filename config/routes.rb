Rails.application.routes.draw do
  devise_for :users

  resources :posts do
    resources :comments, only: [:create, :destroy, :edit, :update,]
  end


  get "up" => "rails/health#show", as: :rails_health_check


  root "posts#index"

end
