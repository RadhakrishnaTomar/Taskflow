class EmailVerificationsController < ApplicationController
  before_action :redirect_if_authenticated

  # GET /verify_email?token=...
  def show
    user = User.find_by(verification_token: params[:token])

    if user.nil? || user.verification_token_expired?
      redirect_to verify_email_resend_path, alert: "Verification link is invalid or has expired. Request a new one below."
    else
      user.verify_email!
      redirect_to root_path, notice: "Email verified successfully! You can now sign in."
    end
  end

  # GET /verify_email/resend
  def new
  end

  # POST /verify_email/resend
  def create
    email = params[:email].to_s.strip.downcase
    user = User.find_by(email: email)

    if user && !user.verified?
      user.generate_verification_token!
      UserMailer.verify_email(user).deliver_later
    end

    # Generic message prevents email enumeration (attackers can't probe which emails exist)
    redirect_to root_path, notice: "If that unverified email exists in our system, a new verification link has been sent."
  end
end