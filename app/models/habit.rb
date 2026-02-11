class Habit < ApplicationRecord
  belongs_to :user
  enum :status, { active: 0, maintenance: 1, archived: 2 }

  validate :limit_active_habits, on: :create
  validates :name, presence: true

  scope :active, -> { where(status: :active) }
  def limit_active_habits
    if user.habits.where(status: :active).count >= 5
     errors.add(:base, "Maximum 5 active habits allowed")
    end
  end
end
