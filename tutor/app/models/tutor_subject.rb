class TutorSubject < ApplicationRecord
  belongs_to :tutor_profile
  belongs_to :subject
end