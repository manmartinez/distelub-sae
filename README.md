# Distelub SAE – Firebird query app

Small Ruby app that runs on a Windows server, connects to a Firebird SQL database via **Sequel** (ORM), and executes queries.

## Directory structure

```
distelub-sae/
├── Gemfile                 # Dependencies (sequel, fb, dotenv)
├── Gemfile.lock            # Locked versions (after bundle install)
├── .env.example            # Example env vars (copy to .env)
├── .env                    # Your connection settings (git-ignored)
├── lib/
│   ├── database.rb        # Sequel Firebird connection from ENV
│   └── query_runner.rb    # Run queries / access tables via Sequel
├── bin/
│   └── run.rb             # Entry script – run a query
└── README.md
```

## Dependencies

| Gem     | Purpose |
|--------|---------|
| **sequel** (~> 5.0) | ORM: datasets, raw SQL, table access. |
| **fb** (~> 0.10) | Firebird driver (used by Sequel's firebird adapter). Requires fbclient.dll on Windows. |
| **dotenv** (~> 2.8) | Loads `.env` into ENV for database config. |

### Windows server requirements

1. **Ruby**  
   Install Ruby (e.g. 3.x) on the Windows server (RubyInstaller or your preferred method).

2. **Firebird client library**  
   The `fb` gem needs the Firebird client:
   - **fbclient.dll** must be on the system PATH, or
   - In the same directory as the app when you run it, or
   - In the Firebird installation `bin` folder (e.g. `C:\Program Files\Firebird\Firebird_3_0\bin`), and that folder on PATH.

   If Firebird Server is installed on the same machine, the client is usually already there. Otherwise install the Firebird client-only package and add its `bin` to PATH.

3. **Bundler**  
   ```bat
   gem install bundler
   bundle install
   ```

## Setup

1. Copy the example env file and set your Firebird connection values:
   ```bat
   copy .env.example .env
   ```
   Edit `.env`: `FB_DATABASE`, `FB_USERNAME`, `FB_PASSWORD`, and optionally `FB_HOST`, `FB_PORT`, `FB_ROLE`, `FB_CHARSET`.

2. Install gems:
   ```bat
   bundle install
   ```

3. Run the sample query:
   ```bat
   bundle exec ruby bin/run.rb
   ```

   Adjust the `SQL` constant in `bin/run.rb` for your real query.

## Config (ENV variables)

The app uses **dotenv** to load `.env` into `ENV`. You can also set these in the system or shell.

| Variable      | Required | Description |
|---------------|----------|-------------|
| `FB_DATABASE` | Yes      | Path to the `.fdb` file (e.g. `C:/data/mydb.fdb`). |
| `FB_USERNAME`| Yes      | Firebird user (e.g. SYSDBA). |
| `FB_PASSWORD`| Yes      | Firebird password. |
| `FB_HOST`    | No       | Server hostname or IP. Leave empty for local. |
| `FB_PORT`    | No       | Port when using remote host (default 3050). |
| `FB_ROLE`    | No       | Firebird role. |
| `FB_CHARSET` | No       | Connection charset (default UTF8). |

## Usage in code

```ruby
require_relative "lib/query_runner"

# Raw SQL – returns array of hashes
rows = QueryRunner.run("SELECT * FROM MY_TABLE WHERE id = ?", 123)

# Sequel dataset (lazy, chainable)
ds = QueryRunner.dataset("SELECT * FROM MY_TABLE")
ds.each { |row| p row }

# Table access (ORM style)
users = QueryRunner.table(:MY_TABLE)
users.where(id: 123).first
users.select(:id, :name).limit(10).to_a

# Direct DB access for advanced Sequel use
DB = Database.db
DB[:MY_TABLE].insert(id: 1, name: "x")
DB[:MY_TABLE].where(id: 1).update(name: "y")
```

## License

Private / internal use as needed.
