class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :courses, foreign_key: :user_id, dependent: :destroy

  has_many :enrollments, dependent: :destroy
  has_many :enrolled_courses, through: :enrollments, source: :course

  has_many :quiz_attempts, dependent: :destroy


  
  ROLES = %w[admin instructor student]

  validates :role, presence: true, inclusion: { in: ROLES}
  validates :name, presence: true

  def admin?
    role = 'admin'
  end

  def instructor?
    role = 'instructor'
  end

  def student?
    role = 'student'
  end


  
end
