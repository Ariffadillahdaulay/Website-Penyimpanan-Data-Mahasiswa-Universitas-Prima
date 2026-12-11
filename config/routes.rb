Rails.application.routes.draw do
  namespace :api do
    resources :mahasiswas, only: [:index, :create, :destroy]
  end
end
