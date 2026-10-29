class DashboardsController < ApplicationController
  before_action :require_correct_role, except: :show

  def show
    redirect_to public_send("#{Current.user.role}_dashboard_path")
  end

  def student
  end

  def tutor
  end

  def administrator
  end

  private

  def require_correct_role
    unless Current.user.role == action_name
      redirect_to dashboard_path,
                  alert: "You are not authorized to access this page."
    end
  end
end