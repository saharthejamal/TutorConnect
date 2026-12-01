module Admin
  class BaseController < ApplicationController
    before_action :require_administrator

    private

    def require_administrator
      unless Current.user&.administrator?
        redirect_to dashboard_path,
                    alert: "You are not authorized to access this page."
      end
    end
  end
end