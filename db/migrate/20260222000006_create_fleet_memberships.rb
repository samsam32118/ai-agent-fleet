class CreateFleetMemberships < ActiveRecord::Migration[7.1]
  def change
    create_table :fleet_memberships do |t|
      t.references :fleet, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :role, default: "viewer", null: false
      t.json :permissions, default: {}
      t.datetime :joined_at

      t.timestamps
    end

    add_index :fleet_memberships, [:fleet_id, :user_id], unique: true
    add_index :fleet_memberships, :role
  end
end