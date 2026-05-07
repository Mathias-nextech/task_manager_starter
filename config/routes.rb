Rails.application.routes.draw do
  devise_for :users

  root "projects#index"

  resources :projects do
    # TODO EXO-02 : Ajoute ici les routes imbriquees pour les taches
    # resources :tasks, except: [:index]
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  get "up" => "rails/health#show", as: :rails_health_check
end
