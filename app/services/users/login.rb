# frozen_string_literal: true

class Users::Login
  def initialize(params)
    @params = params
  end

  def call
    user = User.find_by(email: @params[:email])

    if user && user.valid_password?(@params[:password])

    end
  end
end
