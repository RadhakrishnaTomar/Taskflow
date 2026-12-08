class RegistrationsController < ApplicationController


  def new
    @user = User.new
  end

  def create
    @user = User.create(user_params)

    if @user.save!
      @user.generate_verification_token!
      # UserMailer.verify_email(@user).deliver_later if defined?(UserMailer)
      redirect_to root_path, notice: "Acccount is Created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
  end


  def edit
  end

  def update
  end
   
  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end


end
