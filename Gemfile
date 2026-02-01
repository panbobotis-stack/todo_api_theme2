source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby "3.2.3" # Ή όποια έκδοση έχεις

gem "rails", "~> 7.1" # Ή όποια έκδοση έχεις
gem "sqlite3"
gem "puma", ">= 5.0"
gem "bootsnap", require: false

# --- Τα δικά μας GEMS ---
gem 'bcrypt', '~> 3.1.7'      # Για κωδικούς
gem 'jwt'                     # Για Login
gem 'rack-cors'               # Για να μιλάνε άλλα apps μαζί μας

group :development, :test do
  gem "debug", platforms: %i[ mri mingw x64_mingw ]
  gem 'rspec-rails'
  gem 'factory_bot_rails'
  gem 'faker'
  
  # SWAGGER GEMS
  gem 'rswag-api'
  gem 'rswag-ui'
  gem 'rswag-specs' 
end

group :test do
  gem 'database_cleaner'      # Καθαρίζει τη βάση μετά τα tests
end