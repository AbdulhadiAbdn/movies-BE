# frozen_string_literal: true

class ApplicationController < ActionController::API
  include ResponseRenderer
  include ExceptionHandling
  include ErrorHandlers
  include ActionParamsValidator
end
