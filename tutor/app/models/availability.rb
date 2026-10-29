class Availability < ApplicationRecord
  belongs_to :tutor_profile

  has_many :appointments, dependent: :destroy

  has_one :confirmed_appointment,
          -> { where(status: "confirmed") },
          class_name: "Appointment"

  validates :start_time, presence: true
  validates :end_time, presence: true

  validate :end_time_after_start_time
  validate :start_time_must_be_in_future,
          if: -> { new_record? || will_save_change_to_start_time? }
  validate :must_not_overlap_existing_availability
  validate :times_must_use_30_minute_increments
  validate :duration_must_be_30_minutes

  private

  def end_time_after_start_time
    return if start_time.blank? || end_time.blank?

    if end_time <= start_time
      errors.add(:end_time, "must be after the start time")
    end
  end

  def start_time_must_be_in_future
    return if start_time.blank?

    if start_time <= Time.current
      errors.add(:start_time, "must be in the future")
    end
  end

  def must_not_overlap_existing_availability
    return if tutor_profile_id.blank? || start_time.blank? || end_time.blank?
    return if end_time <= start_time

    overlapping = Availability
                    .where(tutor_profile_id: tutor_profile_id)
                    .where.not(id: id)
                    .where(
                      "start_time < ? AND end_time > ?",
                      end_time,
                      start_time
                    )

    if overlapping.exists?
      errors.add(:base, "Time slot overlaps an existing availability")
    end
  end
  
  def times_must_use_30_minute_increments
  if start_time.present? &&
     (start_time.min % 30 != 0 || start_time.sec != 0)
    errors.add(
      :start_time,
      "must be on the hour or half-hour"
    )
  end

  if end_time.present? &&
     (end_time.min % 30 != 0 || end_time.sec != 0)
    errors.add(
      :end_time,
      "must be on the hour or half-hour"
    )
  end
end

def duration_must_be_30_minutes
  return if start_time.blank? || end_time.blank?

  unless end_time - start_time == 30.minutes
    errors.add(:end_time, "must be exactly 30 minutes after the start time")
  end
end

end