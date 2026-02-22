class CreateRunLogs < ActiveRecord::Migration[7.1]
  def change
    create_table :run_logs do |t|
      t.references :run, null: false, foreign_key: true
      t.string :level, default: "info", null: false
      t.text :message, null: false
      t.json :metadata, default: {}
      t.datetime :timestamp

      t.timestamps
    end

    add_index :run_logs, :run_id
    add_index :run_logs, :level
    add_index :run_logs, :timestamp
  end
end