# frozen_string_literal: true

class UnauthorizedError < StandardError
  attr_accessor :options

  def initialize(message, options = {})
    self.options = options
    super(message)
  end
end
