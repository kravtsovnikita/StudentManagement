Rails.application.routes.draw do
  get "disciplines/index"
  get "users/show"
  root "sessions#new" # При открытии сайта сразу авторизация

  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  resources :students

  # Маршрут для профиля пользователя
  get "/profile", to: "users#show", as: "profile"
  get "schedule", to: "schedule#index"
  post "schedule/generate", to: "schedule#generate"

  get "/disciplines", to: "disciplines#index", as: "disciplines"

  post "/grades", to: "grades#update"
end
