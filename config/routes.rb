Rails.application.routes.draw do
  get 'games/index'
  get 'games/show'
  get 'games/new'
  get 'games/create'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
  resources :games, only: [:index, :show, :new, :create] do
    member do
      get :select_character_phase
      patch :select_character
      patch :start_turn
      patch :take_gold
      patch :draw_cards
      patch :end_turn
      get :select_card_to_keep
      patch :keep_card
      patch :build_card
    end
  end
  root "games#index"
end
