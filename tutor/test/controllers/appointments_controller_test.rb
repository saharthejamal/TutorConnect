require "test_helper"

class AppointmentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @student = User.create!(
      email_address: "bookingstudent@example.com",
      password: "password123",
      role: :student
    )

    @second_student = User.create!(
      email_address: "secondstudent@example.com",
      password: "password123",
      role: :student
    )

    @tutor_user = User.create!(
      email_address: "bookingtutor@example.com",
      password: "password123",
      role: :tutor
    )

    @profile = TutorProfile.create!(
      user: @tutor_user,
      name: "Booking Test Tutor",
      bio: "Experienced tutor"
    )

    start_time = 2.days.from_now.change(hour: 14, min: 0, sec: 0)

    @availability = Availability.create!(
      tutor_profile: @profile,
      start_time: start_time,
      end_time: start_time + 30.minutes
    )

  end

  test "student can book an available time slot" do
    sign_in_as(@student)

    assert_difference("Appointment.count", 1) do
      post appointments_url,
           params: { availability_id: @availability.id }
    end

    assert_redirected_to tutor_url(@profile)

    appointment = Appointment.last

    assert_equal @student, appointment.user
    assert_equal @availability, appointment.availability
    assert_equal "confirmed", appointment.status
  end

  test "students cannot book the same time slot twice" do
    Appointment.create!(
      user: @student,
      availability: @availability,
      status: "confirmed"
    )

    sign_in_as(@second_student)

    assert_no_difference("Appointment.count") do
      post appointments_url,
           params: { availability_id: @availability.id }
    end

    assert_redirected_to tutor_url(@profile)
  end

  test "tutors cannot book appointments" do
    sign_in_as(@tutor_user)

    assert_no_difference("Appointment.count") do
      post appointments_url,
           params: { availability_id: @availability.id }
    end

    assert_redirected_to dashboard_url
  end

    test "students cannot book past time slots" do
    # Create a valid future 30-minute slot
    start_time = 3.days.from_now.change(hour: 14, min: 0, sec: 0)

    past_availability = Availability.create!(
      tutor_profile: @profile,
      start_time: start_time,
      end_time: start_time + 30.minutes
    )

    # Simulate the slot becoming historical
    past_start = 2.days.ago.change(hour: 14, min: 0, sec: 0)

    past_availability.update_columns(
      start_time: past_start,
      end_time: past_start + 30.minutes
    )

    sign_in_as(@student)

    assert_no_difference("Appointment.count") do
      post appointments_url,
          params: { availability_id: past_availability.id }
    end

    assert_redirected_to tutor_url(@profile)
  end
  
    test "administrators cannot book appointments" do
    admin = User.create!(
      email_address: "bookingadmin@example.com",
      password: "password123",
      role: :administrator
    )

    sign_in_as(admin)

    assert_no_difference("Appointment.count") do
      post appointments_url,
           params: { availability_id: @availability.id }
    end

    assert_redirected_to dashboard_url
  end

  test "unauthenticated users cannot book appointments" do
    assert_no_difference("Appointment.count") do
      post appointments_url,
           params: { availability_id: @availability.id }
    end

    assert_redirected_to new_session_url
  end
    test "student can view their own appointments" do
    Appointment.create!(
      user: @student,
      availability: @availability,
      status: "confirmed"
    )

    sign_in_as(@student)
    get appointments_url

    assert_response :success
    assert_select "td", text: "Booking Test Tutor"
    assert_select "td", text: "Confirmed"
  end

  test "student cannot view another student's appointments" do
    Appointment.create!(
      user: @second_student,
      availability: @availability,
      status: "confirmed"
    )

    sign_in_as(@student)
    get appointments_url

    assert_response :success
    assert_select "p", text: "No appointments found."
    assert_select "td", text: "Booking Test Tutor", count: 0
  end

  test "tutor can view appointments booked with them" do
    Appointment.create!(
      user: @student,
      availability: @availability,
      status: "confirmed"
    )

    sign_in_as(@tutor_user)
    get appointments_url

    assert_response :success
    assert_select "td", text: @student.email_address
    assert_select "td", text: "Booking Test Tutor"
  end

  test "administrator can view all appointments" do
    admin = User.create!(
      email_address: "viewadmin@example.com",
      password: "password123",
      role: :administrator
    )

    Appointment.create!(
      user: @student,
      availability: @availability,
      status: "confirmed"
    )

    sign_in_as(admin)
    get appointments_url

    assert_response :success
    assert_select "td", text: @student.email_address
    assert_select "td", text: "Booking Test Tutor"
  end

  test "unauthenticated users cannot view appointments" do
    get appointments_url

    assert_redirected_to new_session_url
  end
    # UC-06 Test 1: Student can cancel their own future appointment
  test "student can cancel their own future appointment" do
    appointment = Appointment.create!(
      user: @student,
      availability: @availability,
      status: "confirmed"
    )

    sign_in_as(@student)

    assert_no_difference("Appointment.count") do
      patch cancel_appointment_url(appointment)
    end

    assert_redirected_to appointments_url
    assert_equal "cancelled", appointment.reload.status
  end

  # UC-06 Test 2: Student cannot cancel another student's appointment
  test "student cannot cancel another student's appointment" do
    appointment = Appointment.create!(
      user: @second_student,
      availability: @availability,
      status: "confirmed"
    )

    sign_in_as(@student)

    patch cancel_appointment_url(appointment)

    assert_response :not_found
    assert_equal "confirmed", appointment.reload.status
  end

  # UC-06 Test 3: Tutor cannot cancel appointments
  test "tutor cannot cancel appointments" do
    appointment = Appointment.create!(
      user: @student,
      availability: @availability,
      status: "confirmed"
    )

    sign_in_as(@tutor_user)

    patch cancel_appointment_url(appointment)

    assert_redirected_to dashboard_url
    assert_equal "confirmed", appointment.reload.status
  end

  # UC-06 Test 4: Administrator cannot cancel appointments
  test "administrator cannot cancel appointments" do
    admin = User.create!(
      email_address: "canceladmin@example.com",
      password: "password123",
      role: :administrator
    )

    appointment = Appointment.create!(
      user: @student,
      availability: @availability,
      status: "confirmed"
    )

    sign_in_as(admin)

    patch cancel_appointment_url(appointment)

    assert_redirected_to dashboard_url
    assert_equal "confirmed", appointment.reload.status
  end

  test "student cannot cancel past appointments" do
    # Create a valid future 30-minute slot
    start_time = 3.days.from_now.change(hour: 14, min: 0, sec: 0)

    past_availability = Availability.create!(
      tutor_profile: @profile,
      start_time: start_time,
      end_time: start_time + 30.minutes
    )

    appointment = Appointment.create!(
      user: @student,
      availability: past_availability,
      status: "confirmed"
    )

    # Simulate the appointment date passing
    past_start = 2.days.ago.change(hour: 14, min: 0, sec: 0)

    past_availability.update_columns(
      start_time: past_start,
      end_time: past_start + 30.minutes
    )

    sign_in_as(@student)

    patch cancel_appointment_url(appointment)

    assert_redirected_to appointments_url
    assert_equal "confirmed", appointment.reload.status
  end

  # UC-06 Test 6: Cancelled time slot can be booked again
  test "cancelled time slot can be booked again while preserving history" do
    original_appointment = Appointment.create!(
      user: @student,
      availability: @availability,
      status: "confirmed"
    )

    # First student cancels the appointment
    sign_in_as(@student)

    patch cancel_appointment_url(original_appointment)

    assert_equal "cancelled", original_appointment.reload.status

    # Second student books the same time slot
    sign_in_as(@second_student)

    assert_difference("Appointment.count", 1) do
      post appointments_url,
           params: { availability_id: @availability.id }
    end

    assert_redirected_to tutor_url(@profile)

    # Original appointment remains cancelled
    assert_equal "cancelled", original_appointment.reload.status

    # New appointment is confirmed
    new_appointment = @availability.appointments.order(:id).last

    assert_equal "confirmed", new_appointment.status
    assert_equal @second_student, new_appointment.user

    # Both appointment records are preserved
    assert_equal 2, @availability.appointments.count
  end

  # UC-06 Test 7: Unauthenticated users cannot cancel appointments
  test "unauthenticated users cannot cancel appointments" do
    appointment = Appointment.create!(
      user: @student,
      availability: @availability,
      status: "confirmed"
    )

    patch cancel_appointment_url(appointment)

    assert_redirected_to new_session_url
    assert_equal "confirmed", appointment.reload.status
  end
end