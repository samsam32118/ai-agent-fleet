# Agent Fleet SaaS

A "Workday for AI Agents" - A comprehensive SaaS platform for managing AI agent fleets with enterprise-grade observability, control, and orchestration.

## Tech Stack

- Ruby on Rails 7.1+
- SQLite database
- Hotwire/Turbo for UI
- Devise for authentication

## Getting Started

### Prerequisites

- Ruby 3.2+
- Rails 7.1+
- SQLite3

### Installation

```bash
bundle install
bin/rails db:setup
bin/rails server
```

### Running Tests

```bash
bundle exec rspec
```

## Project Structure

```
app/
├── controllers/
│   ├── api/v1/        # RESTful API endpoints
│   └── web/           # Web UI controllers
├── models/            # ActiveRecord models
├── services/          # Business logic services
├── jobs/              # Background jobs
└── views/             # ERB templates
```

## Core Features

- **Agents**: AI agents with metadata, status, capabilities
- **Fleets**: Groups of agents for orchestration
- **Runs**: Execution records, logs, outcomes
- **Policies**: Rules and constraints for agent behavior
- **Users**: Operators who control and monitor

## License

MIT