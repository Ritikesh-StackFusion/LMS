class LessonsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_course
  before_action :set_lesson, only: %i[show edit update destroy]
  before_action :ensure_owns_course!, only: [:create, :new]

  
  def index
    @lessons = @course.lessons.order(:position)
  end

  # GET /courses/:course_id/lessons/:id
  def show
  end

  # GET /courses/:course_id/lessons/new
  def new
    @lesson = @course.lessons.build
  end

  # GET /courses/:course_id/lessons/:id/edit
  def edit
  end

  # POST /courses/:course_id/lessons
  def create
    @lesson = @course.lessons.build(lesson_params)

    if @lesson.save
      redirect_to course_lessons_path(@course), notice: "Lesson was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /courses/:course_id/lessons/:id
  def update
    if @lesson.update(lesson_params)
      redirect_to course_lessons_path(@course), notice: "Lesson was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /courses/:course_id/lessons/:id
  def destroy
    @lesson.destroy!
    redirect_to course_lessons_path(@course), notice: "Lesson was successfully destroyed."
  end

  private

  def set_course
    @course = Course.find(params[:course_id])
  end

  def set_lesson
    @lesson = @course.lessons.find(params[:id])
  end

  def ensure_owns_course!
    unless @course.instructor == current_user
      redirect_to courses_path, alert: "You can only manage lessons for your own courses."
    end
  end

  def lesson_params
    params.require(:lesson).permit(:title, :content, :position, :release_date, :video, :pdf)
  end
end
