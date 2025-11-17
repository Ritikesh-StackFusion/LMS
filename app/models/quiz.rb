class Quiz < ApplicationRecord
  belongs_to :course
  belongs_to :lesson


  has_many :quiz_attempts, dependent: :destroy
  has_many :quiz_questions, dependent: :destroy
  

  validates :title, presence: true
  validate :need_to_have_course_or_lesson

  private

  def need_to_have_course_or_lesson
    if course.nil? && lesson.nil?
      errors.add(:base, "Quiz must belong to either a course or a lesson")
    end
  end
end
