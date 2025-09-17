# Build BLAZER_DATABASE_URL dynamically in dev & test
if Rails.env.development? || Rails.env.test?
  db_config = Rails.configuration.database_configuration[Rails.env] || {}
  user      = "reader"
  password  = Rails.application.credentials.dig(:hypershield, :reader_password)
  host      = db_config["host"] || "localhost"
  port      = db_config["port"] || 5432
  database  = db_config["database"] || "#{Rails.application.class.module_parent_name.underscore}_#{Rails.env}"

  ENV["BLAZER_DATABASE_URL"] ||= "postgres://#{user}:#{password}@#{host}:#{port}/#{database}"
end
