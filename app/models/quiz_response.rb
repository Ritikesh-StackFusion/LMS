class QuizResponse < ApplicationRecord
  belongs_to :quiz_attempt
  belongs_to :quiz_question

  validates :answer, presence: true
end
