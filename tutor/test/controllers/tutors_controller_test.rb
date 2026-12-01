require "test_helper"

class TutorsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @student = User.create!(
      email_address: "searchstudent@example.com",
      password: "password123",
      role: :student
    )

    @tutor_user = User.create!(
      email_address: "searchtutor@example.com",
      password: "password123",
      role: :tutor
    )

    @profile = TutorProfile.create!(
      user: @tutor_user,
      name: "Test Tutor",
      bio: "Experienced mathematics tutor"
    )

    @math = Subject.create!(name: "Mathematics")
    @english = Subject.create!(name: "English")

    TutorSubject.create!(
      tutor_profile: @profile,
      subject: @math
    )
  end

  test "student can view tutor search page" do
    sign_in_as(@student)

    get tutors_url

    assert_response :success
    assert_select "h3", text: "Test Tutor"
  end

  test "student can search tutors by subject" do
    sign_in_as(@student)

    get tutors_url(subject_id: @math.id)

    assert_response :success
    assert_select "h3", text: "Test Tutor"
  end

  test "search displays message when no tutors match" do
    sign_in_as(@student)

    get tutors_url(subject_id: @english.id)

    assert_response :success
    assert_select "p", text: "No tutors found for this subject."
  end

  test "student can view tutor profile" do
    sign_in_as(@student)

    get tutor_url(@profile)

    assert_response :success
    assert_select "h1", text: "Test Tutor"
  end

  test "unauthenticated users cannot search tutors" do
    get tutors_url

    assert_redirected_to new_session_url
  end
    test "student can view upcoming tutor availability" do
    sign_in_as(@student)

    start_time = 1.day.from_now.change(hour: 14, min: 0)

    Availability.create!(
      tutor_profile: @profile,
      start_time: start_time,
      end_time: start_time + 30.minutes
    )

    get tutor_url(@profile)

    assert_response :success
    assert_select "h2", text: "Available Tutoring Times"
    assert_select "td", text: "02:00 PM"
    assert_select "td", text: "02:30 PM"
  end

  test "past tutor availability is not displayed" do
    sign_in_as(@student)

    # Create a valid future 30-minute slot
    start_time = 1.day.from_now.change(hour: 14, min: 0, sec: 0)

    availability = Availability.create!(
      tutor_profile: @profile,
      start_time: start_time,
      end_time: start_time + 30.minutes
    )

    # Simulate the slot becoming historical
    past_time = 1.day.ago.change(hour: 14, min: 0, sec: 0)

    availability.update_columns(
      start_time: past_time,
      end_time: past_time + 30.minutes
    )

    get tutor_url(@profile)

    assert_response :success
    assert_select "p", text: "No upcoming availability for this tutor."
  end

  test "student sees message when tutor has no availability" do
    sign_in_as(@student)

    get tutor_url(@profile)

    assert_response :success
    assert_select "p", text: "No upcoming availability for this tutor."
  end
end