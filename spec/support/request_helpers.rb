# frozen_string_literal: true

module Requests
  module JsonHelpers
    def json_response
      JSON.parse(response.body, symbolize_names: true).with_indifferent_access
    end

    def data_response
      json_response[:data]
    end

    def error_response
      json_response[:error]
    end

    def success_response
      json_response[:success]
    end

    def message_response
      json_response[:message]
    end

    def do_request(method:, url:, headers:, params: {}, **options)
      send(method, url, params:, headers:, as: options[:as])
    end
  end

  module AuthHelpers
    def auth_headers(user)
      user_token = create(:user_token, user:)
      {
        'Accept' => 'application/json',
        'Access-Token' => user_token.access_token,
        'Content_type' => 'application/json'
      }
    end

    def basic_auth_value(username, password)
      credentials = Base64.encode64("#{username}:#{password}")
      "Basic #{credentials}".gsub("\n", '')
    end
  end
end

RSpec.configure do |config|
  config.after do
    I18n.locale = I18n.default_locale
  end
end
