class AssignmentsController < ApplicationController
  before_action :set_course
  before_action :set_assignment, only: %i[show edit update destroy]

  def index
    @assignments = @course.assignments
  end

  def show
  end

  def new
    @assignment = @course.assignments.new
  end

  def create
    @assignment = @course.assignments.new(assignment_params)
    if @assignment.save
      redirect_to course_assignments_path(@course), notice: "Assignment created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @assignment.update(assignment_params)
      redirect_to course_assignment_path(@course, @assignment), notice: "Assignment updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @assignment.destroy
    redirect_to course_assignments_path(@course), notice: "Assignment deleted successfully."
  end

  private

  def set_course
    @course = Course.find(params[:course_id])
  end

  def set_assignment
    @assignment = @course.assignments.find(params[:id])
  end

  def assignment_params
    params.require(:assignment).permit(:title, :description, :due_date)
  end
end
