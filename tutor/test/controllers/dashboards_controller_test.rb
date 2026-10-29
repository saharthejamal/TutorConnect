require "test_helper"

class DashboardsControllerTest < ActionDispatch::IntegrationTest
  test "should get student" do
    get dashboards_student_url
    assert_response :success
  end

  test "should get tutor" do
    get dashboards_tutor_url
    assert_response :success
  end

  test "should get administrator" do
    get dashboards_administrator_url
    assert_response :success
  end
end
