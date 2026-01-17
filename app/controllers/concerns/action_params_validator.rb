# frozen_string_literal: true

module ActionParamsValidator
  extend ::ActiveSupport::Concern

  included do
    before_action :validate_params!
  end

  private

  def validate_params!
    method_name = "validate_#{action_name}_params!"
    return unless respond_to?(method_name, true)

    send(method_name)
  rescue RailsParam::InvalidParameterError
    raise(RailsParam::InvalidParameterError)
  end
end
