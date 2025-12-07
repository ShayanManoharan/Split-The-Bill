Rails.application.routes.draw do
  resources :users, only: [:new, :create]
  resources :sessions, only: [:new, :create, :destroy]

  resources :trips do
    resources :participants
    resources :expenses
    get "settlements", to: "trips#settlements"
  end

  root "sessions#new"
end

