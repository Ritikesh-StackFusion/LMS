class Lesson < ApplicationRecord
  belongs_to :course
  has_one_attached :video
  has_one_attached :pdf

  has_many :quizzes, dependent: :destroy

  validates :title, presence: true
  validates :content, presence: true

  validate :instructor_only_add_to_own_course

  private

  def instructor_only_add_to_own_course
    return unless course && user

    if course.user.role == "instructor" && course.user_id != user.id
      errors.add(:course, "must belong to you")
    end
  end
 
  attr_accessor :user

end
