class QuizAttemptsController < ApplicationController
  before_action :set_quiz_attempt, only: %i[ show edit update destroy ]

  # GET /quiz_attempts or /quiz_attempts.json
  def index
    @quiz_attempts = QuizAttempt.all
  end

  # GET /quiz_attempts/1 or /quiz_attempts/1.json
  def show
  end

  # GET /quiz_attempts/new
  def new
    @quiz_attempt = QuizAttempt.new
  end

  # GET /quiz_attempts/1/edit
  def edit
  end


  def create
    @quiz_attempt = QuizAttempt.new(quiz_attempt_params)
    @quiz_attempt.user = current_user
    @quiz_attempt.submitted_at = Time.current
    @quiz_attempt.score = 0

    @quiz_attempt.quiz.quiz_questions.each do |question|
      submitted_answer = params[:quiz_responses][question.id.to_s] rescue nil
      is_correct = question.correct_answer.strip.downcase == submitted_answer.to_s.strip.downcase

      @quiz_attempt.quiz_responses.build(
        quiz_question: question,
        answer: submitted_answer,
        is_correct: is_correct
      )

      @quiz_attempt.score += 1 if is_correct
    end

    if @quiz_attempt.save
      redirect_to course_path(@quiz_attempt.quiz.course), notice: "Quiz submitted successfully. Score: #{@quiz_attempt.score}/#{@quiz_attempt.quiz.quiz_questions.count}"
    else
      render :new, status: :unprocessable_entity
    end
  end


  # PATCH/PUT /quiz_attempts/1 or /quiz_attempts/1.json
  def update
    respond_to do |format|
      if @quiz_attempt.update(quiz_attempt_params)
        format.html { redirect_to @quiz_attempt, notice: "Quiz attempt was successfully updated." }
        format.json { render :show, status: :ok, location: @quiz_attempt }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @quiz_attempt.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /quiz_attempts/1 or /quiz_attempts/1.json
  def destroy
    @quiz_attempt.destroy!

    respond_to do |format|
      format.html { redirect_to quiz_attempts_path, status: :see_other, notice: "Quiz attempt was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_quiz_attempt
      #@quiz_attempt = QuizAttempt.find(params.expect(:id))
      @quiz_attempt = QuizAttempt.find(params[:id])

    end
   
    # Only allow a list of trusted parameters through.
    def quiz_attempt_params
      params.require(:quiz_attempt).permit(:user_id, :quiz_id, :score, :submitted_at,
        quiz_responses_attributes: [:quiz_question_id, :answer])
    end

end
