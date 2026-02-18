#!/usr/bin/env ruby
# frozen_string_literal: true

# Entry point: run a simple query (customize SQL as needed).
# Usage: ruby bin/run.rb   (or from project root: bundle exec ruby bin/run.rb)

$LOAD_PATH.unshift(File.expand_path("../lib", __dir__))
require "query_runner"

# Example: select first 10 rows from a table (adjust table/columns to your schema)
SQL = "SELECT FIRST 10 * FROM RDB$DATABASE"

begin
  rows = QueryRunner.run(SQL)
  rows.each { |row| puts row.inspect }
  puts "\nRows: #{rows.size}"
rescue StandardError => e
  warn "Error: #{e.message}"
  exit 1
end
