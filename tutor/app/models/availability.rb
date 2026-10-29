class Availability < ApplicationRecord
  belongs_to :tutor_profile
  has_many :appointments, dependent: :destroy

has_one :confirmed_appointment,
        -> { where(status: "confirmed") },
        class_name: "Appointment"

  validates :start_time, presence: true
  validates :end_time, presence: true
  validate :end_time_after_start_time

  private

  def end_time_after_start_time
    return if start_time.blank? || end_time.blank?

    if end_time <= start_time
      errors.add(:end_time, "must be after the start time")
    end
  end
end