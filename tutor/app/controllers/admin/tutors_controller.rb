module Admin
  class TutorsController < BaseController
    before_action :set_tutor, only: [:edit, :update]

    def index
      @tutors = TutorProfile.includes(:user, :subjects).order(:name)
    end

    def edit
      @subjects = Subject.order(:name)
    end

    def update
      if @tutor.update(tutor_params)
        redirect_to admin_tutors_path,
                    notice: "Tutor updated successfully."
      else
        @subjects = Subject.order(:name)
        render :edit, status: :unprocessable_entity
      end
    end

    private

    def set_tutor
      @tutor = TutorProfile.find(params[:id])
    end

    def tutor_params
      params.require(:tutor_profile).permit(
        :name,
        :bio,
        subject_ids: []
      )
    end
  end
end