Rails.application.routes.draw do
  get "up" => "rails/health#show"

  namespace :api do
    resources :mahasiswas, only: [:index, :show, :create, :update, :destroy]
  end
end
