# frozen_string_literal: true

RSpec.configure do |config|
  config.before(:all, type: :model) do
    ActiveStorage::Current.url_options = { protocol: 'http', host: 'localhost', port: 3000 }
  end

  config.before(:all, type: :service) do
    ActiveStorage::Current.url_options = { protocol: 'http', host: 'localhost', port: 3000 }
  end
end
