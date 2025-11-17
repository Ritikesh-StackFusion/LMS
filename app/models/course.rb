class Course < ApplicationRecord
  belongs_to :instructor, class_name: "User", foreign_key: :user_id
  has_many :lessons, dependent: :destroy

  has_many :enrollments, dependent: :destroy
  has_many :students, through: :enrollments, source: :user

  has_many :quizzes, dependent: :destroy

  has_many :assignments, dependent: :destroy


  validates :title, presence: true
  validates :description, presence: true

  validate :published_only_if_has_lessons
  private

  def published_only_if_has_lessons
    if published? && lessons.empty?
      errors.add(:published, "cannot be true without at least one lesson.")
    end
  end
  
end
