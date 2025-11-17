class QuizQuestionsController < ApplicationController
  before_action :set_quiz_question, only: %i[ show edit update destroy check_answer ]

  # GET /quiz_questions
  def index
    @quiz_questions = QuizQuestion.all
  end

  # GET /quiz_questions/1
  def show
  end

  # GET /quiz_questions/new
  def new
     @quiz_question = QuizQuestion.new(quiz_id: params[:quiz_id])
  end

  # GET /quiz_questions/1/edit
  def edit
  end

  # POST /quiz_questions
  def create
    @quiz_question = QuizQuestion.new(quiz_question_params)

    respond_to do |format|
      if @quiz_question.save
        format.html { redirect_to @quiz_question, notice: "Quiz question was successfully created." }
        format.json { render :show, status: :created, location: @quiz_question }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @quiz_question.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /quiz_questions/1
  def update
    respond_to do |format|
      if @quiz_question.update(quiz_question_params)
        format.html { redirect_to @quiz_question, notice: "Quiz question was successfully updated." }
        format.json { render :show, status: :ok, location: @quiz_question }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @quiz_question.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /quiz_questions/1
  def destroy
    @quiz_question.destroy!

    respond_to do |format|
      format.html { redirect_to quiz_questions_path, status: :see_other, notice: "Quiz question was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  def check_answer
    @quiz_question = QuizQuestion.find(params[:id])
    selected_option = params[:selected_option]
    quiz = @quiz_question.quiz
    course = quiz.course

    attempt = QuizAttempt.find_or_initialize_by(user: current_user, quiz_id: quiz.id)
    attempt.score ||= 0

    existing_response = QuizResponse.find_by(quiz_attempt_id: attempt.id, quiz_question_id: @quiz_question.id)

    unless existing_response
      is_correct = selected_option.strip.downcase == @quiz_question.correct_answer.strip.downcase

      
      attempt.score += 1 if is_correct
      attempt.submitted_at = Time.current
      attempt.save!

      
      QuizResponse.create!(
        quiz_attempt_id: attempt.id,
        quiz_question_id: @quiz_question.id,
        answer: selected_option,
        is_correct: is_correct
      )
    end

    redirect_to course_path(course), notice: "Your answer was submitted! Score updated."
  end


  private

    def set_quiz_question
      @quiz_question = QuizQuestion.find(params[:id])
    end

    def quiz_question_params
      params.require(:quiz_question).permit(:quiz_id, :question_text, :question_type, :options, :correct_answer)
    end
end
