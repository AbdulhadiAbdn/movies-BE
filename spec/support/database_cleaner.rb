# frozen_string_literal: true

RSpec.configure do |config|
  config.before(:suite) do
    # DatabaseCleaner.strategy = :transaction
    DatabaseCleaner.clean_with(:transaction)
  end

  # config.around(:each) do |example|
  #   DatabaseCleaner.cleaning do
  #     example.run
  #   end
  # end

  config.before do
    DatabaseCleaner.strategy = :transaction
  end

  config.before do
    DatabaseCleaner.start
  end

  config.after do
    DatabaseCleaner.clean
  end

  config.before(:context) do
    DatabaseCleaner.strategy = :transaction
  end

  config.before(:context) do
    DatabaseCleaner.start
  end

  config.after(:context) do
    DatabaseCleaner.clean
  end
end
