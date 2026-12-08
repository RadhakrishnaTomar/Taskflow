class ApplicationController < ActionController::Base
  helper_method :current_user, :logged_in?

  private
  
  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def logged_in?
    current_user.present?
  end

  def redirect_if_authenticated
    redirect_to root_path, notice: "You are already signed in." if logged_in?
  end
end
