class TutorProfile < ApplicationRecord
  belongs_to :user

  has_many :tutor_subjects, dependent: :destroy
  has_many :subjects, through: :tutor_subjects
  has_many :availabilities, dependent: :destroy

  validates :name, presence: true
end