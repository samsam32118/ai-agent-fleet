class CreateAgents < ActiveRecord::Migration[7.1]
  def change
    create_table :agents do |t|
      t.string :name, null: false
      t.text :description
      t.string :agent_type, null: false
      t.string :status, default: "active", null: false
      t.json :capabilities, default: []
      t.json :configuration, default: {}
      t.json :metadata, default: {}
      t.string :health_status, default: "unknown", null: false
      t.datetime :last_ping_at
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end

    add_index :agents, :organization_id
    add_index :agents, :status
    add_index :agents, :health_status
    add_index :agents, :agent_type
  end
end