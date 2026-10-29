class AppointmentsController < ApplicationController
  before_action :require_student, only: [:create]

  def index
  @appointments = Appointment
                    .includes(:user, availability: { tutor_profile: :user })
                    .order(created_at: :desc)

  if Current.user.student?
    @appointments = @appointments.where(user: Current.user)
  elsif Current.user.tutor?
    @appointments = @appointments.where(
      availabilities: {
        tutor_profile_id: Current.user.tutor_profile.id
      }
    ).joins(:availability)
  end
end

  def create
    availability = Availability.find(params[:availability_id])

    if availability.start_time <= Time.current
      redirect_to tutor_path(availability.tutor_profile),
                  alert: "This time slot is no longer available."
      return
    end

    appointment = Current.user.appointments.build(
      availability: availability,
      status: "confirmed"
    )

    if appointment.save
      redirect_to tutor_path(availability.tutor_profile),
                  notice: "Appointment booked successfully!"
    else
      redirect_to tutor_path(availability.tutor_profile),
                  alert: "This time slot has already been booked."
    end
  rescue ActiveRecord::RecordNotUnique
    redirect_to tutor_path(availability.tutor_profile),
                alert: "This time slot has already been booked."
  end

  private

  def require_student
    unless Current.user&.student?
      redirect_to dashboard_path,
                  alert: "Only students can book appointments."
    end
  end
end