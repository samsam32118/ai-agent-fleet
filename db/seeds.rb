# This file should ensure the existence of records required to run the application in every
# environment (production, development, test). The code here should be idempotent so that
# it can be executed at any point in every environment. The data can then be loaded with the
# bin/rails db:seed command (or created alongside the database with db:setup).

# Create a demo organization
demo_org = Organization.find_or_create_by!(slug: "demo") do |org|
  org.name = "Demo Organization"
  org.status = "active"
  org.settings = {
    "plan" => "trial",
    "features" => ["agents", "fleets", "runs", "policies"]
  }
end

# Create an admin user for the demo org
admin_user = User.find_or_create_by!(email: "admin@demo.com") do |user|
  user.name = "Demo Admin"
  user.password = "password123"
  user.password_confirmation = "password123"
  user.role = "admin"
  user.status = "active"
  user.organization = demo_org
end

# Create sample agents
agent1 = Agent.find_or_create_by!(name: "GPT-4 Assistant", organization: demo_org) do |agent|
  agent.agent_type = "gpt-4"
  agent.description = "General purpose AI assistant using GPT-4"
  agent.status = "active"
  agent.health_status = "healthy"
  agent.capabilities = ["text", "code", "analysis"]
  agent.configuration = {
    "model" => "gpt-4-turbo",
    "temperature" => 0.7,
    "max_tokens" => 4096
  }
  agent.metadata = {
    "version" => "1.0.0",
    "provider" => "OpenAI"
  }
end

agent2 = Agent.find_or_create_by!(name: "Claude Analyst", organization: demo_org) do |agent|
  agent.agent_type = "claude-3"
  agent.description = "Analytical AI assistant using Claude 3"
  agent.status = "active"
  agent.health_status = "healthy"
  agent.capabilities = ["text", "analysis", "reasoning"]
  agent.configuration = {
    "model" => "claude-3-opus",
    "temperature" => 0.5,
    "max_tokens" => 8192
  }
  agent.metadata = {
    "version" => "1.0.0",
    "provider" => "Anthropic"
  }
end

# Create a sample fleet
production_fleet = Fleet.find_or_create_by!(name: "Production Fleet", organization: demo_org) do |fleet|
  fleet.description = "Production-ready agent fleet"
  fleet.fleet_type = "production"
  fleet.status = "active"
  fleet.configuration = {
    "scaling" => { "min" => 1, "max" => 10 },
    "load_balancing" => "round_robin"
  }
end

# Add agents to fleet
FleetAgent.find_or_create_by!(fleet: production_fleet, agent: agent1) do |fa|
  fa.role = "primary"
  fa.added_by = admin_user
  fa.added_at = Time.current
end

FleetAgent.find_or_create_by!(fleet: production_fleet, agent: agent2) do |fa|
  fa.role = "secondary"
  fa.added_by = admin_user
  fa.added_at = Time.current
end

# Create a sample policy
security_policy = Policy.find_or_create_by!(name: "Default Security Policy", organization: demo_org) do |policy|
  policy.description = "Basic security constraints for all agents"
  policy.policy_type = "security"
  policy.enforcement_level = "warning"
  policy.status = "active"
  policy.rules = {
    "max_tokens_per_request" => 10000,
    "allowed_domains" => ["internal", "trusted"],
    "require_approval_for_external" => true
  }
end

puts "Seeded database with demo organization, users, agents, and fleets!"