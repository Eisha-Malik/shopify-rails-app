Rails.application.routes.draw do
  devise_for :users    
  authenticated :user do
    root "products#index", as: :authenticated_root
  end
  
  devise_scope :user do
    root "devise/sessions#new"
  end

  post '/connect_shopify', to: 'shopify#connect'

  get "up" => "rails/health#show", as: :rails_health_check
end