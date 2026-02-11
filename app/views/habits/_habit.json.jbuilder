json.extract! habit, :id, :name, :status, :started_at, :last_completed_at, :user_id, :created_at, :updated_at
json.url habit_url(habit, format: :json)
