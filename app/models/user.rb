class User < ApplicationRecord
  # bcrypt
  has_secure_password

  validates :username, presence: true, uniqueness: true, length: { minimum: 3, maximum: 50 }
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, length: { minimum: 2 }, if: -> { new_record? || !password.nil? }
  validates :role, presence: true, inclusion: { in: %w[usuario admin cocinero] }

  # opcional
  def admin?
    role == "admin"
  end

  def cocinero?
    role == "cocinero"
  end

  def usuario?
    role == "usuario"
  end
end
