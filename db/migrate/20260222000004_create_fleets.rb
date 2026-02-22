class CreateFleets < ActiveRecord::Migration[7.1]
  def change
    create_table :fleets do |t|
      t.string :name, null: false
      t.text :description
      t.string :fleet_type, default: "development", null: false
      t.string :status, default: "active", null: false
      t.json :configuration, default: {}
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end

    add_index :fleets, :organization_id
    add_index :fleets, :status
    add_index :fleets, :fleet_type
  end
end