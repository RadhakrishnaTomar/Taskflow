Rails.application.routes.draw do
  get 'home/index'
  root "home#index" 
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
  get "/signup", to: "registrations#new",  as: :signup
  post "/signup", to: "registrations#create"

  # get  "/login",  to: "sessions#new",         as: :login
  get  "/verify_email",        to: "email_verifications#show",   as: :verify_email
  get "/verify_email/resend",  to: "email_verifications#new",    as: :verify_email_resend
  post "/verify_email/resend", to: "email_verifications#create"

  get "/login", to: "sessions#new", as: :login
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy", as: :logout

  get "/dashboard", to: "dashboard#index", as: :dashboard

  resources :password_resets, only: [:new, :create, :edit, :update]
end
