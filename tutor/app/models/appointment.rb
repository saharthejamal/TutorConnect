class Appointment < ApplicationRecord
  belongs_to :user
  belongs_to :availability

  validates :status, presence: true
  validates :status, inclusion: { in: %w[confirmed cancelled] }

  validates :availability_id,
            uniqueness: {
              conditions: -> { where(status: "confirmed") }
            },
            if: :confirmed?
  
  def confirmed?
    status == "confirmed"
  end

  def cancelled?
    status == "cancelled"
  end
end