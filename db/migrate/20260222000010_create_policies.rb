class CreatePolicies < ActiveRecord::Migration[7.1]
  def change
    create_table :policies do |t|
      t.string :name, null: false
      t.text :description
      t.string :policy_type, null: false
      t.json :rules, default: {}
      t.string :enforcement_level, default: "advisory", null: false
      t.string :status, default: "draft", null: false
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end

    add_index :policies, :organization_id
    add_index :policies, :policy_type
    add_index :policies, :enforcement_level
    add_index :policies, :status
  end
end