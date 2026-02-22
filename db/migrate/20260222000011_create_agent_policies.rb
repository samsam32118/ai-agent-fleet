class CreateAgentPolicies < ActiveRecord::Migration[7.1]
  def change
    create_table :agent_policies do |t|
      t.references :agent, null: false, foreign_key: true
      t.references :policy, null: false, foreign_key: true

      t.timestamps
    end

    add_index :agent_policies, [:agent_id, :policy_id], unique: true
  end
end