# frozen_string_literal: true

require_relative "database"

# Runs queries via Sequel (ORM). Use Database.db for direct dataset access.
class QueryRunner
  # Run raw SQL and return an array of hashes (Sequel style).
  def self.run(sql, *params)
    Database.db[sql, *params].to_a
  end

  # Run raw SQL and return a Sequel dataset (lazy, chainable).
  def self.dataset(sql, *params)
    Database.db[sql, *params]
  end

  # Table access: QueryRunner.table(:my_table) => dataset for that table
  def self.table(name)
    Database.db[name]
  end
end
