Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :properties, only: [:index, :show] do
        member do
          post :update_price
        end
      end
    end

    namespace :nocache do
      namespace :v1 do
        resources :properties, only: [:index, :show]
      end
    end
  end
end
