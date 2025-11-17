class SubmissionsController < ApplicationController
  before_action :set_course
  before_action :set_assignment

  before_action :set_submission, only: %i[ show edit update destroy ]

  # GET /submissions or /submissions.json
  def index
    @submissions = Submission.all
  end

  # GET /submissions/1 or /submissions/1.json
  def show
  end

  # GET /submissions/new
  def new
    @submission = @assignment.submissions.new
  end

  # GET /submissions/1/edit
  def edit
  end

  # POST /submissions or /submissions.json
  def create
    @submission = @assignment.submissions.new(submission_params)
    @submission.user = current_user
    @submission.submitted_at = Time.current

    if @submission.save
      redirect_to course_path(@course), notice: "Assignment submitted successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end


  # PATCH/PUT /submissions/1 or /submissions/1.json
  def update
    respond_to do |format|
      if @submission.update(submission_params)
        format.html { redirect_to @submission, notice: "Submission was successfully updated." }
        format.json { render :show, status: :ok, location: @submission }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @submission.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /submissions/1 or /submissions/1.json
  def destroy
    @submission.destroy!

    respond_to do |format|
      format.html { redirect_to submissions_path, status: :see_other, notice: "Submission was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_submission
      @course = Course.find(params[:course_id])
    end
    
    def set_course
      @course = Course.find(params[:course_id])
    end

    def set_assignment
      @assignment = @course.assignments.find(params[:assignment_id])
    end

    # Only allow a list of trusted parameters through.
    def submission_params
      params.require(:submission).permit(:assignment_id, :user_id, :submitted_at, :grade, :feedback, :file)
    end
end
