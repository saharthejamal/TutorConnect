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

    @availability = Availability.create!(
      tutor_profile: @profile,
      start_time: 2.days.from_now,
      end_time: 2.days.from_now + 1.hour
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
    past_availability = Availability.create!(
      tutor_profile: @profile,
      start_time: 2.days.ago,
      end_time: 2.days.ago + 1.hour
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
end