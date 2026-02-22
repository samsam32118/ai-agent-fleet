class CreateAgentAssignments < ActiveRecord::Migration[7.1]
  def change
    create_table :agent_assignments do |t|
      t.references :agent, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :role, default: "viewer", null: false
      t.datetime :assigned_at

      t.timestamps
    end

    add_index :agent_assignments, [:agent_id, :user_id], unique: true
    add_index :agent_assignments, :role
  end
end