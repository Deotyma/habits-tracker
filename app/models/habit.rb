class Habit < ApplicationRecord
  belongs_to :user
  enum :status, { active: 0, maintenance: 1, archived: 2 }

  has_many :habit_logs, dependent: :destroy

  validate :limit_active_habits, on: :create
  validates :name, presence: true

  scope :active, -> { where(status: :active) }
  def limit_active_habits
    if user.habits.where(status: :active).count >= 5
     errors.add(:base, "Maximum 5 active habits allowed")
    end
  end

  def current_streak
      logs = habit_logs.order(date: :desc)
  
      streak = 0
      expected_date = Date.current
  
      logs.each do |log|
        break unless log.date == expected_date
      
        streak += 1
        expected_date -= 1
      end
    
      streak
    end
  end
