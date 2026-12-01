class User < ApplicationRecord
  has_secure_password

  has_many :sessions, dependent: :destroy
  has_one :tutor_profile, dependent: :destroy
  has_many :appointments, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  enum :role, {
    student: 0,
    tutor: 1,
    administrator: 2
  }

  validates :email_address,
            presence: true,
            uniqueness: true,
            format: { with: URI::MailTo::EMAIL_REGEXP }

  validates :role, presence: true
end