class Instructor::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_instructor!

  def index
    @courses = current_user.courses.includes(:enrollments, :assignments, :quizzes)

    @student_count = Enrollment.joins(:course)
                               .where("courses.user_id = ?", current_user.id)
                               .distinct
                               .count(:user_id)

    @assignment_count = Assignment.joins(:course)
                                  .where("courses.user_id = ?", current_user.id)
                                  .count

    @quiz_count = Quiz.joins(:course)
                      .where("courses.user_id = ?", current_user.id)
                      .count

    @recent_submissions = Submission.joins(assignment: :course)
                                    .where("courses.user_id = ?", current_user.id)
                                    .includes(:user, :assignment)
                                    .order(submitted_at: :desc)
                                    .limit(5)
  end

  private

  def ensure_instructor!
    redirect_to root_path, alert: "Access denied!" unless current_user.role == "instructor"
  end
end
