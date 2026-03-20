Rails.application.routes.draw do
  root "plants#index"

  resources :plants, only: [ :index, :show ]
  resources :categories, only: [ :index, :show ]
  resources :care_guides, only: [ :index, :show ]

  get "about", to: "pages#about"

  # keep this (default Rails stuff)
  get "up" => "rails/health#show", as: :rails_health_check
end
