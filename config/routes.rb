Rails.application.routes.draw do
  mount Rswag::Ui::Engine => "/api-docs"
  mount Rswag::Api::Engine => "/api-docs"
  resources :products
  devise_for :users,
    path: "api/v1/users",
    path_names: { sign_in: "login", sign_out: "logout", registration: "signup" },
    controllers: {
      sessions: "api/v1/users/sessions",
      registrations: "api/v1/users/registrations"
    }

    namespace :api do
      namespace :v1 do
        resources :groups
        resources :products do
          resources :related_products, only: [ :index ]
          collection do
            get :search
          end
        end
        get "profile", to: "profile#show"
      end
    end

  get "up" => "rails/health#show", as: :rails_health_check
end
