Rails.application.routes.draw do
  # Clothing items resources
  resources :clothing_items

  # Root path
  root "clothing_items#index"

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
