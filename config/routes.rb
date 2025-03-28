Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :client_master_classes
      resources :client_phone
      resources :clients
      resources :groups
      resources :master_classes
      resources :prices
      resources :holding_times
      resources :languages
      resources :formats
      resources :type_mks
      resources :categories_of_visitors
      resources :amount_groups
      resources :events
      resources :cities
    end
  end
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
