require "test_helper"

class PagesControllerTest < ActionDispatch::IntegrationTest
  test "should get login" do
    get pages_login_url
    assert_response :success
  end

  test "should get student" do
    get pages_student_url
    assert_response :success
  end

  test "should get tutor" do
    get pages_tutor_url
    assert_response :success
  end

  test "should get admin" do
    get pages_admin_url
    assert_response :success
  end
end
