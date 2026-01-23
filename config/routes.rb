Rails.application.routes.draw do
  root "forum_threads#index"

  # Authentication
  resource :session, only: [:new, :create, :destroy]
  get "/login",  to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  # Users
  # Users
  resources :users, only: [:new, :create, :show] do
    member do
      get :following
      get :followers
    end
  end
  get "/signup", to: "users#new"
  get "/profile", to: "users#show"
  
  resources :relationships, only: [:create, :destroy]

  # Forum
  resources :forum_threads, only: [:index, :show, :new, :create] do
    resources :comments, only: :create
  end

  resources :comment_likes, only: [:create, :destroy]

  namespace :admin do
    root to: "dashboard#index"
    resources :users, only: [:index, :destroy]
    resources :forum_threads, only: [:index, :destroy]
    resources :comments, only: [:index, :destroy]
  end
end
