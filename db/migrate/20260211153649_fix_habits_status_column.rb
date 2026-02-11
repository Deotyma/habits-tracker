class FixHabitsStatusColumn < ActiveRecord::Migration[8.1]
  def up
    # 1️ Remplacer les NULL existants par 0
    execute <<-SQL
      UPDATE habits
      SET status = 0
      WHERE status IS NULL
    SQL

    # 2️ Puis ajouter la contrainte
    change_column :habits, :status, :integer, default: 0, null: false
  end

  def down
    change_column :habits, :status, :integer
  end
end
