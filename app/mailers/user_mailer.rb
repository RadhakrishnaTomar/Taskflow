class UserMailer < ApplicationMailer
  default from: "TaskFlow <no-reply@taskflow.local>"

  def verify_email(user)
    @user = user
    @verification_url = verify_email_url(token: @user.verification_token)

    mail(
      to: @user.email,
      subject: "Verify your TaskFlow email address"
    )
  end

  def password_reset(user)
    @user = user
    @reset_url = edit_password_reset_url(@user.reset_password_token)
    mail(
      to: @user.email,
      subject: "Reset your TaskFlow password"
    )
  end
end