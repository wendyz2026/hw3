Rails.application.routes.draw do
  root to: "places#index"
  resources :places
  resources :entries, only: [:new, :create]
end
