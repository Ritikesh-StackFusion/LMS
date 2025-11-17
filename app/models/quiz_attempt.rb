class QuizAttempt < ApplicationRecord
  belongs_to :user
  belongs_to :quiz

  has_many :quiz_responses, dependent: :destroy

  accepts_nested_attributes_for :quiz_responses
end
