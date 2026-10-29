require "test_helper"

class DashboardsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @student = User.create!(
      email_address: "teststudent@example.com",
      password: "password123",
      role: :student
    )

    @tutor = User.create!(
      email_address: "testtutor@example.com",
      password: "password123",
      role: :tutor
    )

    @administrator = User.create!(
      email_address: "testadmin@example.com",
      password: "password123",
      role: :administrator
    )
  end

  test "student can access student dashboard" do
    sign_in_as(@student)

    get student_dashboard_url

    assert_response :success
  end

  test "tutor can access tutor dashboard" do
    sign_in_as(@tutor)

    get tutor_dashboard_url

    assert_response :success
  end

  test "administrator can access administrator dashboard" do
    sign_in_as(@administrator)

    get administrator_dashboard_url

    assert_response :success
  end

  test "student cannot access administrator dashboard" do
    sign_in_as(@student)

    get administrator_dashboard_url

    assert_redirected_to dashboard_url
  end
end