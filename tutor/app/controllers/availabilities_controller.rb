class AvailabilitiesController < ApplicationController
  before_action :require_tutor
  before_action :set_availability, only: [:edit, :update, :destroy]

  def index
    @availabilities = tutor_profile.availabilities.order(:start_time)
  end

  def new
    @availability = tutor_profile.availabilities.build
  end

    def create
    @availability = tutor_profile.availabilities.build(availability_params)

    start_time = @availability.start_time
    end_time = @availability.end_time

    # Validate the selected time range
    if start_time.blank? || end_time.blank?
        @availability.errors.add(:base, "Start time and end time are required.")
        render :new, status: :unprocessable_entity
        return
    end

    if start_time <= Time.current
        @availability.errors.add(:start_time, "must be in the future")
        render :new, status: :unprocessable_entity
        return
    end

    if end_time <= start_time
        @availability.errors.add(:end_time, "must be after the start time")
        render :new, status: :unprocessable_entity
        return
    end

    # Both times must be on the hour or half-hour
    if [start_time, end_time].any? { |time| time.min % 30 != 0 || time.sec != 0 }
        @availability.errors.add(
        :base,
        "Start and end times must be on the hour or half-hour."
        )
        render :new, status: :unprocessable_entity
        return
    end

    # The selected duration must contain complete 30-minute slots
    if (end_time - start_time) % 30.minutes != 0
        @availability.errors.add(
        :base,
        "Availability must be in 30-minute increments."
        )
        render :new, status: :unprocessable_entity
        return
    end

    # Build individual 30-minute slots
    slots = []

    current_start = start_time

    while current_start < end_time
        slots << tutor_profile.availabilities.build(
        start_time: current_start,
        end_time: current_start + 30.minutes
        )

        current_start += 30.minutes
    end

    # Validate all slots before saving any
    invalid_slots = slots.reject(&:valid?)

    if invalid_slots.any?
        invalid_slots.each do |slot|
        slot.errors.full_messages.each do |message|
            @availability.errors.add(:base, message)
        end
        end

        render :new, status: :unprocessable_entity
        return
    end

    # Save all slots together
    ActiveRecord::Base.transaction do
        slots.each(&:save!)
    end

    redirect_to availabilities_path,
                notice: "#{slots.length} availability slots created successfully."
    end

  def edit
  end

  def update
    if @availability.confirmed_appointment.present?
      redirect_to availabilities_path,
                  alert: "Booked availability cannot be edited."
      return
    end

    if @availability.update(availability_params)
      redirect_to availabilities_path,
                  notice: "Availability updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

    def destroy
    if @availability.appointments.exists?
        redirect_to availabilities_path,
                    alert: "Availability with appointment history cannot be deleted."
        return
    end

    @availability.destroy!
    redirect_to availabilities_path,
                notice: "Availability deleted successfully."
    end

  private

  def tutor_profile
    @tutor_profile ||= Current.user.tutor_profile
  end

  def set_availability
    @availability = tutor_profile.availabilities.find(params[:id])
  end

  def availability_params
    params.require(:availability).permit(:start_time, :end_time)
  end

  def require_tutor
    unless Current.user&.tutor?
      redirect_to dashboard_path,
                  alert: "Only tutors can manage availability."
    end
  end
end