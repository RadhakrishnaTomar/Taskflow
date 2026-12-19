class PasswordResetsController < ApplicationController
  before_action :redirect_if_authenticated
  before_action :set_user_by_token, only: [:edit, :update]

  def new
  end

  def create
    email = params[:email].to_s.strip.downcase
    user = User.find_by(email: email)

    if user&.verified?
      user.generate_verification_token!
      UserMailer.password_reset(user).deliver_later
    end
    redirect_to logout_path, notice: "If that verified email exists, we've sent password reset instructions."
  end

  def edit
  end

  def update
    if password_params[:password].blank?
      @user.errors.add(:password, "can not be blank")
       return render :edit, status: :unprocessable_entity
    end

    if @user.update(password_params)
      @user.clear_reset_password_token
      redirect_to login_path, notice: "Your password has been reset. Please sign in."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_user_by_token
    @user = User.find_by(reset_password_token: params[:id])
    if @user.nil? || @user.reset_password_token_expired?
      redirect_to new_password_reset_path, alert: "Password reset link is invalid or has expired."
    end
  end

  def password_params
    params.require(:user).permit(:password, :password_confirmation)
  end
end