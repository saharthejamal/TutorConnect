Rails.application.routes.draw do
  resources :tutors, only: [:index, :show]

  resources :availabilities,
            only: [:index, :new, :create, :edit, :update, :destroy]

  resource :session
  resources :passwords, param: :token

  resources :appointments, only: [:index, :create] do
    patch :cancel, on: :member
  end

  # Administrator management
namespace :admin do
  resources :users, only: [:index, :edit, :update]
  resources :tutors, only: [:index, :edit, :update]
end

  get "dashboard", to: "dashboards#show", as: :dashboard

  get "student/dashboard", to: "dashboards#student"
  get "tutor/dashboard", to: "dashboards#tutor"
  get "administrator/dashboard", to: "dashboards#administrator"

  get "up" => "rails/health#show", as: :rails_health_check

  root "dashboards#show"
end