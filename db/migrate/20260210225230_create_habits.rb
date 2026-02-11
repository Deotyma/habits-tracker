class CreateHabits < ActiveRecord::Migration[8.1]
  def change
    create_table :habits do |t|
      t.string :name
      t.integer :status, default: 0, null: false
      t.date :started_at
      t.date :last_completed_at
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
