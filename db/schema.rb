# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.1].define(version: 2026_02_22_000013) do
  create_table "agent_assignments", force: :cascade do |t|
    t.integer "agent_id", null: false
    t.integer "user_id", null: false
    t.string "role", default: "viewer", null: false
    t.datetime "assigned_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["agent_id", "user_id"], name: "index_agent_assignments_on_agent_id_and_user_id", unique: true
    t.index ["agent_id"], name: "index_agent_assignments_on_agent_id"
    t.index ["role"], name: "index_agent_assignments_on_role"
    t.index ["user_id"], name: "index_agent_assignments_on_user_id"
  end

  create_table "agent_policies", force: :cascade do |t|
    t.integer "agent_id", null: false
    t.integer "policy_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["agent_id", "policy_id"], name: "index_agent_policies_on_agent_id_and_policy_id", unique: true
    t.index ["agent_id"], name: "index_agent_policies_on_agent_id"
    t.index ["policy_id"], name: "index_agent_policies_on_policy_id"
  end

  create_table "agents", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.string "agent_type", null: false
    t.string "status", default: "active", null: false
    t.json "capabilities", default: []
    t.json "configuration", default: {}
    t.json "metadata", default: {}
    t.string "health_status", default: "unknown", null: false
    t.datetime "last_ping_at"
    t.integer "organization_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["agent_type"], name: "index_agents_on_agent_type"
    t.index ["health_status"], name: "index_agents_on_health_status"
    t.index ["organization_id"], name: "index_agents_on_organization_id"
    t.index ["status"], name: "index_agents_on_status"
  end

  create_table "fleet_agents", force: :cascade do |t|
    t.integer "fleet_id", null: false
    t.integer "agent_id", null: false
    t.string "role", default: "primary", null: false
    t.datetime "added_at"
    t.integer "added_by_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["added_by_id"], name: "index_fleet_agents_on_added_by_id"
    t.index ["agent_id"], name: "index_fleet_agents_on_agent_id"
    t.index ["fleet_id", "agent_id"], name: "index_fleet_agents_on_fleet_id_and_agent_id", unique: true
    t.index ["fleet_id"], name: "index_fleet_agents_on_fleet_id"
    t.index ["role"], name: "index_fleet_agents_on_role"
  end

  create_table "fleet_memberships", force: :cascade do |t|
    t.integer "fleet_id", null: false
    t.integer "user_id", null: false
    t.string "role", default: "viewer", null: false
    t.json "permissions", default: {}
    t.datetime "joined_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["fleet_id", "user_id"], name: "index_fleet_memberships_on_fleet_id_and_user_id", unique: true
    t.index ["fleet_id"], name: "index_fleet_memberships_on_fleet_id"
    t.index ["role"], name: "index_fleet_memberships_on_role"
    t.index ["user_id"], name: "index_fleet_memberships_on_user_id"
  end

  create_table "fleet_policies", force: :cascade do |t|
    t.integer "fleet_id", null: false
    t.integer "policy_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["fleet_id", "policy_id"], name: "index_fleet_policies_on_fleet_id_and_policy_id", unique: true
    t.index ["fleet_id"], name: "index_fleet_policies_on_fleet_id"
    t.index ["policy_id"], name: "index_fleet_policies_on_policy_id"
  end

  create_table "fleets", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.string "fleet_type", default: "development", null: false
    t.string "status", default: "active", null: false
    t.json "configuration", default: {}
    t.integer "organization_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["fleet_type"], name: "index_fleets_on_fleet_type"
    t.index ["organization_id"], name: "index_fleets_on_organization_id"
    t.index ["status"], name: "index_fleets_on_status"
  end

  create_table "organizations", force: :cascade do |t|
    t.string "name", null: false
    t.string "slug", null: false
    t.json "settings", default: {}
    t.string "status", default: "active", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_organizations_on_slug", unique: true
    t.index ["status"], name: "index_organizations_on_status"
  end

  create_table "policies", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.string "policy_type", null: false
    t.json "rules", default: {}
    t.string "enforcement_level", default: "advisory", null: false
    t.string "status", default: "draft", null: false
    t.integer "organization_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["enforcement_level"], name: "index_policies_on_enforcement_level"
    t.index ["organization_id"], name: "index_policies_on_organization_id"
    t.index ["policy_type"], name: "index_policies_on_policy_type"
    t.index ["status"], name: "index_policies_on_status"
  end

  create_table "policy_violations", force: :cascade do |t|
    t.integer "policy_id", null: false
    t.integer "agent_id", null: false
    t.integer "run_id"
    t.string "violation_type"
    t.json "details", default: {}
    t.string "severity", default: "medium", null: false
    t.boolean "resolved", default: false, null: false
    t.datetime "resolved_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["agent_id"], name: "index_policy_violations_on_agent_id"
    t.index ["policy_id"], name: "index_policy_violations_on_policy_id"
    t.index ["resolved"], name: "index_policy_violations_on_resolved"
    t.index ["run_id"], name: "index_policy_violations_on_run_id"
    t.index ["severity"], name: "index_policy_violations_on_severity"
  end

  create_table "run_logs", force: :cascade do |t|
    t.integer "run_id", null: false
    t.string "level", default: "info", null: false
    t.text "message", null: false
    t.json "metadata", default: {}
    t.datetime "timestamp"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["level"], name: "index_run_logs_on_level"
    t.index ["run_id"], name: "index_run_logs_on_run_id"
    t.index ["timestamp"], name: "index_run_logs_on_timestamp"
  end

  create_table "runs", force: :cascade do |t|
    t.integer "agent_id", null: false
    t.integer "initiated_by_id", null: false
    t.string "status", default: "pending", null: false
    t.string "task_type", null: false
    t.json "input_data", default: {}
    t.json "output_data", default: {}
    t.json "metrics", default: {}
    t.json "error_details", default: {}
    t.datetime "started_at"
    t.datetime "completed_at"
    t.integer "duration_ms"
    t.integer "cost_cents", default: 0
    t.json "tags", default: []
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["agent_id"], name: "index_runs_on_agent_id"
    t.index ["created_at"], name: "index_runs_on_created_at"
    t.index ["initiated_by_id"], name: "index_runs_on_initiated_by_id"
    t.index ["status"], name: "index_runs_on_status"
    t.index ["task_type"], name: "index_runs_on_task_type"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "name", null: false
    t.string "role", default: "operator", null: false
    t.string "status", default: "active", null: false
    t.integer "organization_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["organization_id"], name: "index_users_on_organization_id"
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["role"], name: "index_users_on_role"
    t.index ["status"], name: "index_users_on_status"
  end

  add_foreign_key "agent_assignments", "agents"
  add_foreign_key "agent_assignments", "users"
  add_foreign_key "agent_policies", "agents"
  add_foreign_key "agent_policies", "policies"
  add_foreign_key "agents", "organizations"
  add_foreign_key "fleet_agents", "agents"
  add_foreign_key "fleet_agents", "fleets"
  add_foreign_key "fleet_agents", "users", column: "added_by_id"
  add_foreign_key "fleet_memberships", "fleets"
  add_foreign_key "fleet_memberships", "users"
  add_foreign_key "fleet_policies", "fleets"
  add_foreign_key "fleet_policies", "policies"
  add_foreign_key "fleets", "organizations"
  add_foreign_key "policies", "organizations"
  add_foreign_key "policy_violations", "agents"
  add_foreign_key "policy_violations", "policies"
  add_foreign_key "policy_violations", "runs"
  add_foreign_key "run_logs", "runs"
  add_foreign_key "runs", "agents"
  add_foreign_key "runs", "users", column: "initiated_by_id"
  add_foreign_key "users", "organizations"
end
