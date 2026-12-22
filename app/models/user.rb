class User < ApplicationRecord

  has_many :projects, dependent: :destroy
  has_many :project_memberships, dependent: :destroy
  has_many :shared_projects, through: :project_memberships, source: :project
  has_secure_password
  before_validation :normalize_email

  VALID_EMAIL_REGEX = /\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i
  PASSWORD_COMPLEXITY_REGEX = /\A(?=.*[a-z])(?=.*[A-Z])(?=.*\d).+\z/

  validates :name, presence: true, length: { minimum: 2, maximum: 50 }
  validates :email, presence: true,
                    length: { maximum: 255 },
                    format: { with: VALID_EMAIL_REGEX },
                    uniqueness: { case_sensitive: false }
  validates :password, length: { minimum: 8 },
                       format: {
                         with: PASSWORD_COMPLEXITY_REGEX,
                         message: "must include at least 1 uppercase letter, 1 lowercase letter, and 1 number"
                       },
                       if: -> { new_record? || password.present? }

  def verified?
    email_verified_at.present?
  end

  def generate_verification_token!
    update!(
      verification_token: SecureRandom.urlsafe_base64(32),
      verification_sent_at: Time.current
    )
  end

  def verification_token_expired?
    verification_sent_at.nil? || verification_sent_at < 24.hours.ago
  end

  def verify_email!
    update!(
      email_verified_at: Time.current,
      verification_token: nil,
      verification_sent_at: nil
    )
  end

  def generate_verification_token!
    update!(reset_password_token: SecureRandom.urlsafe_base64(32), reset_password_sent_at: Time.current)
  end

  def reset_password_token_expired?
    reset_password_sent_at.nil? || reset_password_sent_at < 1.hour.ago
  end
  
  def clear_reset_password_token
    update(reset_password_token: nil, reset_password_sent_at: nil)
  end

  private

  def normalize_email
    self.email = email.to_s.strip.downcase
  end
end