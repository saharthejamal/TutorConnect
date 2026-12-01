require "test_helper"

class AvailabilitiesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @tutor = User.create!(
      email_address: "availabilitytutor@example.com",
      password: "password123",
      role: :tutor
    )

@profile = TutorProfile.create!(
  user: @tutor,
  name: "Test Tutor",
  bio: "Mathematics tutor"
)

    @student = User.create!(
      email_address: "availabilitystudent@example.com",
      password: "password123",
      role: :student
    )

    @start_time = 3.days.from_now.change(
      hour: 14,
      min: 0,
      sec: 0
    )
  end

  test "tutor can view their availability" do
    sign_in_as(@tutor)

    get availabilities_url

    assert_response :success
  end

  test "tutor can create a 30 minute availability slot" do
    sign_in_as(@tutor)

    assert_difference("Availability.count", 1) do
      post availabilities_url, params: {
        availability: {
          start_time: @start_time,
          end_time: @start_time + 30.minutes
        }
      }
    end

    assert_redirected_to availabilities_url
  end

  test "tutor cannot create overlapping availability" do
    Availability.create!(
      tutor_profile: @profile,
      start_time: @start_time,
      end_time: @start_time + 30.minutes
    )

    sign_in_as(@tutor)

    assert_no_difference("Availability.count") do
      post availabilities_url, params: {
        availability: {
          start_time: @start_time,
          end_time: @start_time + 30.minutes
        }
      }
    end

    assert_response :unprocessable_entity
  end

  test "tutor can create multiple 30 minute availability slots at once" do
    sign_in_as(@tutor)

    assert_difference("Availability.count", 4) do
      post availabilities_url, params: {
        availability: {
          start_time: @start_time,
          end_time: @start_time + 2.hours
        }
      }
    end

    assert_redirected_to availabilities_url

    slots = @profile.availabilities
                    .where(start_time: @start_time...(@start_time + 2.hours))
                    .order(:start_time)

    assert_equal 4, slots.count

    slots.each_with_index do |slot, index|
      expected_start = @start_time + (index * 30.minutes)

      assert_equal expected_start, slot.start_time
      assert_equal expected_start + 30.minutes, slot.end_time
    end
  end

  test "tutor cannot create availability at invalid minutes" do
    sign_in_as(@tutor)

    invalid_start = @start_time + 15.minutes

    assert_no_difference("Availability.count") do
      post availabilities_url, params: {
        availability: {
          start_time: invalid_start,
          end_time: invalid_start + 30.minutes
        }
      }
    end

    assert_response :unprocessable_entity
  end

  test "tutor cannot create past availability" do
    sign_in_as(@tutor)

    past_start = 2.days.ago.change(hour: 14, min: 0, sec: 0)

    assert_no_difference("Availability.count") do
      post availabilities_url, params: {
        availability: {
          start_time: past_start,
          end_time: past_start + 30.minutes
        }
      }
    end

    assert_response :unprocessable_entity
  end

  test "tutor can edit their own unbooked availability" do
    availability = Availability.create!(
      tutor_profile: @profile,
      start_time: @start_time,
      end_time: @start_time + 30.minutes
    )

    sign_in_as(@tutor)

    new_start = @start_time + 1.hour

    patch availability_url(availability), params: {
      availability: {
        start_time: new_start,
        end_time: new_start + 30.minutes
      }
    }

    assert_redirected_to availabilities_url
    assert_equal new_start, availability.reload.start_time
  end

  test "tutor can delete their own unbooked availability" do
    availability = Availability.create!(
      tutor_profile: @profile,
      start_time: @start_time,
      end_time: @start_time + 30.minutes
    )

    sign_in_as(@tutor)

    assert_difference("Availability.count", -1) do
      delete availability_url(availability)
    end

    assert_redirected_to availabilities_url
  end

  test "tutor cannot edit booked availability" do
    availability = Availability.create!(
      tutor_profile: @profile,
      start_time: @start_time,
      end_time: @start_time + 30.minutes
    )

    Appointment.create!(
      user: @student,
      availability: availability,
      status: "confirmed"
    )

    sign_in_as(@tutor)

    original_start = availability.start_time

    patch availability_url(availability), params: {
      availability: {
        start_time: @start_time + 1.hour,
        end_time: @start_time + 90.minutes
      }
    }

    assert_redirected_to availabilities_url
    assert_equal original_start, availability.reload.start_time
  end

  test "tutor cannot delete booked availability" do
    availability = Availability.create!(
      tutor_profile: @profile,
      start_time: @start_time,
      end_time: @start_time + 30.minutes
    )

    Appointment.create!(
      user: @student,
      availability: availability,
      status: "confirmed"
    )

    sign_in_as(@tutor)

    assert_no_difference("Availability.count") do
      delete availability_url(availability)
    end

    assert_redirected_to availabilities_url
  end

  test "student cannot manage availability" do
    sign_in_as(@student)

    get availabilities_url

    assert_redirected_to dashboard_url
  end

  test "administrator cannot manage availability" do
    admin = User.create!(
      email_address: "availabilityadmin@example.com",
      password: "password123",
      role: :administrator
    )

    sign_in_as(admin)

    get availabilities_url

    assert_redirected_to dashboard_url
  end

  test "tutor cannot move availability into the past" do
  availability = Availability.create!(
    tutor_profile: @profile,
    start_time: @start_time,
    end_time: @start_time + 30.minutes
  )

  sign_in_as(@tutor)

  past_start = 2.days.ago.change(hour: 14, min: 0, sec: 0)

  patch availability_url(availability), params: {
    availability: {
      start_time: past_start,
      end_time: past_start + 30.minutes
    }
  }

  assert_response :unprocessable_entity
  assert_equal @start_time, availability.reload.start_time
end

test "tutor cannot edit another tutor's availability" do
  other_tutor = User.create!(
    email_address: "othertutor@example.com",
    password: "password123",
    role: :tutor
  )

other_profile = TutorProfile.create!(
  user: other_tutor,
  bio: "Science tutor",
  name: "Other Test Tutor"
)

  availability = Availability.create!(
    tutor_profile: other_profile,
    start_time: @start_time,
    end_time: @start_time + 30.minutes
  )

  sign_in_as(@tutor)

  patch availability_url(availability), params: {
    availability: {
      start_time: @start_time + 1.hour,
      end_time: @start_time + 90.minutes
    }
  }

  assert_response :not_found
  assert_equal @start_time, availability.reload.start_time
end

test "tutor cannot delete another tutor's availability" do
  other_tutor = User.create!(
    email_address: "othertutor@example.com",
    password: "password123",
    role: :tutor
  )

other_profile = TutorProfile.create!(
  user: other_tutor,
  bio: "Science tutor",
  name: "Other Test Tutor"
)

availability = Availability.create!(
  tutor_profile: other_profile,
  start_time: @start_time,
  end_time: @start_time + 30.minutes
)

  sign_in_as(@tutor)

  assert_no_difference("Availability.count") do
    delete availability_url(availability)
  end

  assert_response :not_found
end

test "tutor cannot delete availability with cancelled appointment history" do
  availability = Availability.create!(
    tutor_profile: @profile,
    start_time: @start_time,
    end_time: @start_time + 30.minutes
  )

  appointment = Appointment.create!(
    user: @student,
    availability: availability,
    status: "cancelled"
  )

  sign_in_as(@tutor)

  assert_no_difference("Availability.count") do
    assert_no_difference("Appointment.count") do
      delete availability_url(availability)
    end
  end

  assert_redirected_to availabilities_url
  assert_equal "cancelled", appointment.reload.status
  assert_equal availability.id, appointment.availability_id
end

test "tutor cannot create a range that overlaps existing availability" do
  existing_start = @start_time + 1.hour

  Availability.create!(
    tutor_profile: @profile,
    start_time: existing_start,
    end_time: existing_start + 30.minutes
  )

  sign_in_as(@tutor)

  assert_no_difference("Availability.count") do
    post availabilities_url, params: {
      availability: {
        start_time: @start_time,
        end_time: @start_time + 2.hours
      }
    }
  end

  assert_response :unprocessable_entity
end

end