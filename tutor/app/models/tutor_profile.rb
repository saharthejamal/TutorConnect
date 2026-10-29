class TutorProfile < ApplicationRecord
  belongs_to :user

  has_many :tutor_subjects, dependent: :destroy
  has_many :subjects, through: :tutor_subjects
end