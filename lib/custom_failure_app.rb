# frozen_string_literal: true

class CustomFailureApp < Devise::FailureApp
  include ResponseRenderer

  def respond
    json_error
  end

  private

  def json_error
    self.status = 401
    self.content_type = 'application/json'

    self.response_body = { success: false, error: i18n_message }.to_json
  end
end
