# frozen_string_literal: true

require "dotenv/load"
require "sequel"

# Loads Firebird connection config from ENV and exposes a Sequel::Database.
# See .env.example for required variables.
# Sequel's firebird adapter uses the fb gem (requires fbclient.dll on Windows).
module Database
  # Firebird path: "host/port:path" or "path" for local
  def self.build_database_uri
    host = ENV["FB_HOST"].to_s.strip
    db   = ENV.fetch("FB_DATABASE")
    return db if host.empty?
    port = ENV["FB_PORT"] || "3050"
    "#{host}/#{port}:#{db}"
  end

  def self.connect
    opts = {
      adapter: :firebird,
      database: build_database_uri,
      user: ENV.fetch("FB_USERNAME"),
      password: ENV.fetch("FB_PASSWORD"),
      charset: ENV["FB_CHARSET"] || "UTF8"
    }
    opts[:role] = ENV["FB_ROLE"] if ENV["FB_ROLE"].to_s != ""
    Sequel.connect(opts)
  end

  # Single shared connection for the app (reconnect each time if you prefer short-lived connections).
  def self.db
    @db ||= connect
  end

  def self.disconnect
    @db&.disconnect
    @db = nil
  end

  def self.with_connection
    conn = connect
    yield conn
  ensure
    conn&.disconnect
  end
end
