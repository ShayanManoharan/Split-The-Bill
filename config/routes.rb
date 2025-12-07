Rails.application.routes.draw do
  resources :users, only: [:new, :create]
  resources :sessions, only: [:new, :create]
  delete "sessions", to: "sessions#destroy", as: :session

  resources :trips do
    resources :participants
    resources :expenses
    member do
      get "settlements"
    end
  end

  root "sessions#new"
end

