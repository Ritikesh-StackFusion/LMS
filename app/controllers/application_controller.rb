class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  
  before_action :devise_permmited_parameters, if: :devise_controller?

  def after_sign_in_path_for(resource)
    case resource.role
      when 'admin'
        motor_admin_path
      when 'instructor'
        instructor_dashboard_path
      when 'student'
        # student_dashboard_path
        root_path
      else
        root_path
      end
  end

  private

  def devise_permmited_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :role])
    devise_parameter_sanitizer.permit(:account_update, keys: [:name, :role])
  end


  protected

  def authenticate_user!
    unless user_signed_in?
      flash[:alert] = "You must be logged in to view this course."
      redirect_to new_user_session_path
    end
  end

  def authenticate_instructor!
    authenticate_user!
    unless current_user.role == "instructor"
      redirect_to root_path, alert: "Access denied! Instructors only."
    end
  end
  

end
