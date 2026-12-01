module Admin
  class UsersController < BaseController
    before_action :set_user, only: [:edit, :update]

    def index
      @users = User.order(:email_address)
    end

    def edit
    end

    def update
      if @user == Current.user && user_params[:role].present? &&
         user_params[:role] != @user.role
        flash.now[:alert] = "You cannot change your own role."
        render :edit, status: :unprocessable_entity
        return
      end

      if @user.update(user_params)
        redirect_to admin_users_path,
                    notice: "User updated successfully."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    private

    def set_user
      @user = User.find(params[:id])
    end

    def user_params
      params.require(:user).permit(:email_address, :role)
    end
  end
end