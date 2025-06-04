class User < ApplicationRecord
  # bcrypt
  
  has_secure_password

  validates :username, presence: true, uniqueness: true, length: { minimum: 3, maximum: 50 }
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, length: { minimum: 2 }, if: -> { new_record? || !password.nil? }
  validates :role, presence: true, inclusion: { in: %w[usuario admin cocinero] }

  validate :only_one_admin, if: -> { role == "admin" }

  def only_one_admin
    if User.where(role: "admin").exists?
      errors.add(:role, "ya existe un administrador registrado")
    end
  end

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

  has_many :orders, dependent: :destroy

end
