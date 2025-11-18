Rails.application.routes.draw do
  mount Motor::Admin => "/motor_admin"
  resources :submissions
  resources :assignments
  resources :quiz_responses
  resources :quiz_attempts
  resources :quiz_questions
  resources :quizzes
  resources :enrollments
  # resources :lessons
  # resources :courses
  get "home/index"
  get "contactus", to: "home#contactus"
  devise_for :users

  resources :quiz_questions do
    post :check_answer, on: :member
  end


  namespace :admin do
    get "dashboard/index"
    get "dashboard", to: "dashboard#index"
  end

  namespace :instructor do
    get "dashboard", to: "dashboard#index"
    resources :submissions, only: [ :edit, :update ]
  end

  namespace :student do
    get "dashboard", to: "dashboard#index"
  end

  resources :courses do
    resources :lessons
    resources :enrollments,  only: [ :create ]
    resources :quizzes
    resources :assignments do
      resources :submissions, only: [ :new, :create, :index, :show ]
    end
  end

  resources :quiz_attempts do
    resources :quiz_responses, only: [ :index, :show ]
  end
  # resources :quiz_responses

  root "home#index"
end
