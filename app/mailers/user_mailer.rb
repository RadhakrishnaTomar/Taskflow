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
end