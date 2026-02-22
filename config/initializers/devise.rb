# Devise configuration
Devise.setup do |config|
  # Mailer configuration
  config.mailer_sender = 'noreply@agentfleet.app'

  # ORM
  require 'devise/orm/active_record'

  # Case insensitive keys
  config.case_insensitive_keys = [:email]

  # Strip whitespace keys
  config.strip_whitespace_keys = [:email]

  # Skip session storage for API-only mode
  config.skip_session_storage = [:http_auth]

  # Timeouts
  config.timeout_in = 1.day

  # Password encryption
  config.pepper = ENV.fetch('DEVISE_PEPPER', 'change_this_to_a_long_random_string_in_production')
  config.stretches = Rails.env.test? ? 1 : 12

  # Invite email changes
  config.reconfirmable = true

  # Password length
  config.password_length = 8..128

  # Email regex
  config.email_regexp = /\A[^@\s]+@[^@\s]+\z/

  # Session expiration
  config.expire_all_remember_me_on_sign_out = true

  # Encryption salt
  config.encryptor = :bcrypt

  # Scoping
  config.sign_out_via = :delete

  # Resend confirmation
  config.resend_unlock_keys = [:email]
end