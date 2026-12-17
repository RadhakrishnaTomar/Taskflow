class SessionsController < ApplicationController
  before_action :redirect_if_authenticated, only:[:new, :create]
  
  def new
  end

  def create
    email = params[:email].to_s.strip.downcase
    user = User.find_by(email: email)

    if user&.authenticate(params[:password])
      unless user.verified?
        flash.now[:alert] = "Please verify your email address before signing in"
        return render :new, status: :unprocessable_entity
      end

      forwarding_url = session[:forwarding_url]
      reset_session
      session[:user_id] = user.id
      redirect_to(forwarding_url || dashboard_path, notice: "Welcome back, #{user.name}!")
    else
      flash.now[:alert] = "Invalid email or password."
      render :new, status: :unprocessable_entity
    end  
  end

  def destroy
    reset_session
    redirect_to root_path, notice: "You have been signed out."
  end
end