# app/controllers/instructor/submissions_controller.rb

class Instructor::SubmissionsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_submission

  def edit
  end

  def update
    if @submission.update(submission_params)
      redirect_to instructor_dashboard_path, notice: "Grade updated successfully."
    else
      redirect_to instructor_dashboard_path, alert: "Failed to update grade."
    end
  end

  private

  def set_submission
    @submission = Submission.find(params[:id])
  end

  def submission_params
    params.require(:submission).permit(:grade)
  end
end
