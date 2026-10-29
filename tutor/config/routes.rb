
Rails.application.routes.draw do
  root "pages#login"

  get "/login", to: "pages#login"
  get "/student", to: "pages#student"
  get "/tutor", to: "pages#tutor"
  get "/admin", to: "pages#admin"
end

