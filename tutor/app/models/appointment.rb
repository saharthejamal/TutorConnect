class Appointment < ApplicationRecord
  belongs_to :user
  belongs_to :availability

  validates :status, presence: true
  validates :availability_id, uniqueness: true
end