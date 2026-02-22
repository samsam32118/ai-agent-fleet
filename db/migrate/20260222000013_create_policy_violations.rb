class CreatePolicyViolations < ActiveRecord::Migration[7.1]
  def change
    create_table :policy_violations do |t|
      t.references :policy, null: false, foreign_key: true
      t.references :agent, null: false, foreign_key: true
      t.references :run, foreign_key: true
      t.string :violation_type
      t.json :details, default: {}
      t.string :severity, default: "medium", null: false
      t.boolean :resolved, default: false, null: false
      t.datetime :resolved_at

      t.timestamps
    end

    add_index :policy_violations, :policy_id
    add_index :policy_violations, :agent_id
    add_index :policy_violations, :run_id
    add_index :policy_violations, :severity
    add_index :policy_violations, :resolved
  end
end