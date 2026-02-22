class CreateFleetAgents < ActiveRecord::Migration[7.1]
  def change
    create_table :fleet_agents do |t|
      t.references :fleet, null: false, foreign_key: true
      t.references :agent, null: false, foreign_key: true
      t.string :role, default: "primary", null: false
      t.datetime :added_at
      t.references :added_by, foreign_key: { to_table: :users }

      t.timestamps
    end

    add_index :fleet_agents, [:fleet_id, :agent_id], unique: true
    add_index :fleet_agents, :role
  end
end