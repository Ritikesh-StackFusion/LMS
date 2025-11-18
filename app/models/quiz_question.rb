class QuizQuestion < ApplicationRecord
  belongs_to :quiz
  has_many :quiz_responses

  QUESTION_TYPES = [ "MCQ", "short_answer" ]

  validates :question_text, presence: true
  validates :question_type, inclusion: { in: QUESTION_TYPES }

  validate :validate_mcq_options

  def validate_mcq_options
    if question_type == "MCQ" && options.blank?
      errors.add(:options, "must be provided for MCQ type")
    end
  end
end
