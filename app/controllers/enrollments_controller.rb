class EnrollmentsController < ApplicationController
  before_action :set_enrollment, only: %i[ show edit update destroy ]

  def index
    @enrollments = Enrollment.all
  end

  def show
  end

  def new
    @enrollment = Enrollment.new
  end

  def edit
  end

  def create
    @enrollment = Enrollment.new(enrollment_params)
    @enrollment.user = current_user
    @enrollment.enrolled_on ||= Date.today

    if Enrollment.exists?(user: current_user, course: @enrollment.course)
      redirect_to courses_path, alert: "You are already enrolled in this course."
    elsif @enrollment.save
      redirect_to @enrollment.course, notice: "Successfully enrolled!"
    else
      render :new, status: :unprocessable_entity
    end
  end


  def update
    respond_to do |format|
      if @enrollment.update(enrollment_params)
        format.html { redirect_to @enrollment, notice: "Enrollment was successfully updated." }
        format.json { render :show, status: :ok, location: @enrollment }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @enrollment.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @enrollment.destroy!

    respond_to do |format|
      format.html { redirect_to enrollments_path, status: :see_other, notice: "Enrollment was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
  
    def set_enrollment
      @enrollment = Enrollment.find(params.expect(:id))
    end

    
    def enrollment_params
      params.expect(enrollment: [ :user_id, :course_id, :enrolled_on ])
    end
end
