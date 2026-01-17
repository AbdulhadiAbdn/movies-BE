# frozen_string_literal: true

module ExceptionHandling
  extend ActiveSupport::Concern

  included do
    rescue_from ActiveRecord::RecordInvalid, with: :handle_exception
    rescue_from ActiveRecord::RecordNotSaved, with: :render_validation_error
    rescue_from ActiveRecord::RecordNotDestroyed, with: :render_validation_error
    rescue_from(ActiveRecord::RecordNotFound, with: :return_404_error) # if Rails.env.production?

    # Handle Rails Bad Request error with custom method
    rescue_from ActionController::ParameterMissing, with: :return_400_error

    # Handle Range Error with custom method
    rescue_from RangeError, with: :return_range_error

    # Handle Foreign key violation error with custom json response
    rescue_from ActiveRecord::InvalidForeignKey, ActiveRecord::DeleteRestrictionError do
      render(
        json: {
          success: false,
          error: I18n.t('base.invalid_foreign_key'),
          status_code: 404
        },
        status: :not_found
      )
    end

    rescue_from RailsParam::InvalidParameterError, with: :render_bad_request_error
    rescue_from UnauthorizedError, with: :render_unauthorized_error

    # Handle Faraday Timeout Error

    rescue_from ActiveRecord::RecordNotUnique do |e|
      # TODO: implment Rollbar.error(e)

      render_unprocessable_entity(message: RecordNotUniqueHandler.new(e).message)
    end

    rescue_from JWT::DecodeError, with: :return_403_error
    rescue_from BadRequestError, with: :render_bad_request_error
  end
end
