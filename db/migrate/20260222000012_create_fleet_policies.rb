class CreateFleetPolicies < ActiveRecord::Migration[7.1]
  def change
    create_table :fleet_policies do |t|
      t.references :fleet, null: false, foreign_key: true
      t.references :policy, null: false, foreign_key: true

      t.timestamps
    end

    add_index :fleet_policies, [:fleet_id, :policy_id], unique: true
  end
end