class CoursesController < ApplicationController
  before_action :authenticate_user!, only: [:index]
  before_action :set_course, only: %i[ show edit update destroy ]
  before_action :authorize_instructor!, only: [:edit, :update, :destroy]

  def index
    if current_user.role == "instructor"
      @courses = Course.where(user_id: current_user.id)
    else
      @courses = Course.where(published: true).order(created_at: :desc)
    end

    query = "%#{params[:q].downcase}%" if params[:q].present?

    if current_user.role == "instructor"
      @courses = Course.where(user_id: current_user.id)
      @courses = @courses.where("LOWER(title) LIKE ? OR LOWER(description) LIKE ?", query, query) if query
    else
      @courses = Course.where(published: true)
      @courses = @courses.where("LOWER(title) LIKE ? OR LOWER(description) LIKE ?", query, query) if query
    end
  
  end

  def show
    if current_user.role == "instructor" && @course.user_id != current_user.id
      redirect_to courses_path, alert: "Access denied to another instructor's course." and return
    end

    @lessons = @course.lessons.order(:position) if show_lessons?
    @quizzes = @course.quizzes.includes(:quiz_questions)

  end

  def new
    @course = Course.new
  end

  def edit; end

  def create
    @course = Course.new(course_params)

    respond_to do |format|
      if @course.save
        format.html { redirect_to @course, notice: "Course was successfully created." }
        format.json { render :show, status: :created, location: @course }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @course.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @course.update(course_params)
        format.html { redirect_to @course, notice: "Course was successfully updated." }
        format.json { render :show, status: :ok, location: @course }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @course.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @course.destroy!

    respond_to do |format|
      format.html { redirect_to courses_path, status: :see_other, notice: "Course was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private

    def set_course
      @course = Course.find(params[:id]) # FIXED
    end

    def authorize_instructor!
      if current_user.role == "instructor" && @course.user_id != current_user.id
        redirect_to courses_path, alert: "You are not authorized to modify this course."
      end
    end

    def course_params
      params.require(:course).permit(:title, :description, :published, :user_id) # FIXED
    end

    def show_lessons?
      return false unless user_signed_in?

      current_user.admin? ||
        (current_user.instructor? && @course.user_id == current_user.id) ||
        (current_user.student? && current_user.enrolled_courses.include?(@course))
    end
end
