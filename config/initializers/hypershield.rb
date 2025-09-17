# Specify which environments to use Hypershield
Hypershield.enabled = Rails.env.production? || Rails.env.development?

# Specify the schema to use and columns to show and hide
Hypershield.schemas = {
  hypershield: {
    # columns to hide
    # matches table.column
    hide: ["encrypted", "password", "token", "secret", "seekrits.content"],
    # overrides hide
    # matches table.column
    show: []
  }
}

# Log SQL statements
Hypershield.log_sql = false
