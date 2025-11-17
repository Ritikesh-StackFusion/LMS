class Submission < ApplicationRecord
  belongs_to :assignment
  belongs_to :user

  has_one_attached :file

  validates :file, presence: true

end
