ActiveSupport::Inflector.inflections(:en) do |inflect|
  inflect.irregular 'fleet_agent', 'fleet_agents'
  inflect.irregular 'fleet_membership', 'fleet_memberships'
  inflect.irregular 'agent_assignment', 'agent_assignments'
  inflect.irregular 'agent_policy', 'agent_policies'
  inflect.irregular 'fleet_policy', 'fleet_policies'
  inflect.irregular 'run_log', 'run_logs'
  inflect.irregular 'policy_violation', 'policy_violations'
end