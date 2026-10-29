class TutorsController < ApplicationController
  def index
    @subjects = Subject.order(:name)
    @tutors = TutorProfile.includes(:subjects).order(:name)

    if params[:subject_id].present?
      @tutors = @tutors.joins(:subjects)
                       .where(subjects: { id: params[:subject_id] })
                       .distinct
    end
  end

  def show
    @tutor = TutorProfile.includes(:subjects).find(params[:id])
  end
end