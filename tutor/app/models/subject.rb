class Subject < ApplicationRecord
  has_many :tutor_subjects, dependent: :destroy
  has_many :tutor_profiles, through: :tutor_subjects
end