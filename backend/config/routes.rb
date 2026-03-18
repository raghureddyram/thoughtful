Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :packages, only: [:index, :create]
      post "sort", to: "packages#sort"
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
