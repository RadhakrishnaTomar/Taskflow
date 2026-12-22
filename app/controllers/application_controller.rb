class ApplicationController < ActionController::Base
  include Pundit::Authorization

  helper_method :current_user, :logged_in?

  private
  
  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def logged_in?
    current_user.present?
  end

  def authenticate_user!
    return if logged_in?
    session[:forwarding_url] = request.original_url if request.get?

    respond_to do |format|
      format.html { redirect_to login_path, alert: "Please sign in to continue." }
      format.json { render json: { error: "Unauthorized" }, status: :unauthorized }
    end
  end

  def redirect_if_authenticated
    redirect_to root_path, notice: "You are already signed in." if logged_in?
  end
end
