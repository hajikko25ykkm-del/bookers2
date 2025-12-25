Rails.application.routes.draw do
  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
  devise_for :users

  resources :users, only: [:new, :show,  :index, :edit, :update]
  resources :books

  root to: 'homes#top'
  get 'home/about' => 'homes#about', as: 'about'
  get "up" => "rails/health#show", as: :rails_health_check

end
