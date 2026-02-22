class CreateRuns < ActiveRecord::Migration[7.1]
  def change
    create_table :runs do |t|
      t.references :agent, null: false, foreign_key: true
      t.references :initiated_by, null: false, foreign_key: { to_table: :users }
      t.string :status, default: "pending", null: false
      t.string :task_type, null: false
      t.json :input_data, default: {}
      t.json :output_data, default: {}
      t.json :metrics, default: {}
      t.json :error_details, default: {}
      t.datetime :started_at
      t.datetime :completed_at
      t.integer :duration_ms
      t.integer :cost_cents, default: 0
      t.json :tags, default: []

      t.timestamps
    end

    add_index :runs, :agent_id
    add_index :runs, :initiated_by_id
    add_index :runs, :status
    add_index :runs, :task_type
    add_index :runs, :created_at
  end
end